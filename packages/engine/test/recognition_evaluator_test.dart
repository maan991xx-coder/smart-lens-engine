import 'package:smart_lens_engine/evaluation.dart';
import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'test_lexicon.dart';

const centre = BoundingBox(top: 0.2, left: 0.2, bottom: 0.8, right: 0.8);

EvaluationSample sample(String expected, List<Detection> detections) =>
    EvaluationSample(
      photo: '$expected/x.jpg',
      expected: expected,
      detections: detections,
    );

void main() {
  final lexicon = testLexicon();
  final words = ReviewIgnoringWordSource(lexicon);

  test(
    'the review-ignoring source includes drafts but never blocked labels',
    () {
      expect(words.approvedForLabel('cat', childAge: 4)?.id, 'cat');
      expect(lexicon.approvedForLabel('cat', childAge: 4), isNull);
      expect(words.approvedForLabel('person', childAge: 4), isNull);
      expect(words.approvedForLabel('book', childAge: 4), isNull);
    },
  );

  test('counts correct, missed, wrong and silent per threshold', () {
    final samples = [
      sample('cup', [const Detection('cup', 0.9, centre)]),
      sample('cup', [const Detection('cup', 0.7, centre)]),
      sample('cat', [const Detection('cup', 0.9, centre)]),
      sample(expectNothing, [const Detection('sports ball', 0.75, centre)]),
      sample(expectNothing, []),
    ];
    final results = RecognitionEvaluator.evaluate(
      samples: samples,
      words: words,
      childAge: 4,
      thresholds: [0.65, 0.8],
    );

    final low = results.first;
    expect(low.targets, 3);
    expect(low.correct, 2);
    expect(low.wrongWord, 2);
    expect(low.nothingKeptSilent, 1);
    expect(low.wrongPhotos, hasLength(2));

    final high = results.last;
    expect(high.correct, 1);
    expect(high.missed, 1);
    expect(high.wrongWord, 1);
    expect(high.nothingKeptSilent, 2);
  });

  test('recommends the threshold with the most correct and no wrong words', () {
    final samples = [
      sample('cup', [const Detection('cup', 0.9, centre)]),
      sample('cup', [const Detection('cup', 0.72, centre)]),
      sample(expectNothing, [const Detection('sports ball', 0.66, centre)]),
    ];
    final results = RecognitionEvaluator.evaluate(
      samples: samples,
      words: words,
      childAge: 4,
      thresholds: [0.6, 0.7, 0.8],
    );
    final best = RecognitionEvaluator.recommend(results)!;
    expect(best.threshold, 0.7);
    expect(best.correct, 2);
  });

  test('recommends nothing when every threshold makes a mistake', () {
    final results = RecognitionEvaluator.evaluate(
      samples: [
        sample('cat', [const Detection('cup', 0.99, centre)]),
      ],
      words: words,
      childAge: 4,
      thresholds: [0.6, 0.9],
    );
    expect(RecognitionEvaluator.recommend(results), isNull);
  });
}
