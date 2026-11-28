import 'dart:convert';
import 'dart:io';

import 'package:smart_lens_engine/evaluation.dart';
import 'package:smart_lens_engine/smart_lens_engine.dart';

/// Measures how often the device would name photos correctly, name them
/// wrongly, or stay silent, at each confidence threshold.
///
/// Usage: `dart run smart_lens_engine:evaluate_recognition <detections.json> <lexicon.json> [age]`
/// The detections file comes from `tools/recognition_eval/run_detector.py`.
/// Draft entries are included, so words can be measured before review.
void main(List<String> args) {
  if (args.length < 2 || args.length > 3) {
    stderr.writeln(
      'usage: evaluate_recognition <detections.json> <lexicon.json> [age]',
    );
    exit(64);
  }
  final age = args.length == 3 ? int.tryParse(args[2]) : 4;
  if (age == null) {
    stderr.writeln('age must be a whole number');
    exit(64);
  }

  final lexicon = Lexicon.fromJsonString(File(args[1]).readAsStringSync());
  final words = ReviewIgnoringWordSource(lexicon);
  final samples = parseSamples(
    jsonDecode(File(args[0]).readAsStringSync()) as Map<String, Object?>,
  );

  final unknown = {
    for (final s in samples)
      if (s.expected != expectNothing && !words.labels.contains(s.expected))
        s.expected,
  };
  if (unknown.isNotEmpty) {
    stderr.writeln(
      'Not in the lexicon, counted as photos to stay silent on: '
      '${unknown.join(', ')}',
    );
  }
  final usable = [
    for (final s in samples)
      unknown.contains(s.expected)
          ? EvaluationSample(
              photo: s.photo,
              expected: expectNothing,
              detections: s.detections,
            )
          : s,
  ];

  final thresholds = [for (var t = 60; t <= 95; t += 5) t / 100];
  final results = RecognitionEvaluator.evaluate(
    samples: usable,
    words: words,
    childAge: age,
    thresholds: thresholds,
  );

  final targets = results.first.targets;
  final nothing = results.first.nothingSamples;
  stdout.writeln(
    '${usable.length} photos: $targets of known objects, '
    '$nothing to stay silent on. Child age $age.\n',
  );
  stdout.writeln(
    '| Threshold | Named correctly | Stayed silent | Named WRONG |',
  );
  stdout.writeln('|---|---|---|---|');
  for (final r in results) {
    final silent = r.missed + r.nothingKeptSilent;
    stdout.writeln(
      '| ${r.threshold.toStringAsFixed(2)} '
      '| ${r.correct}/$targets (${(r.coverage * 100).round()}%) '
      '| $silent '
      '| ${r.wrongWord} |',
    );
  }

  final best = RecognitionEvaluator.recommend(results);
  stdout.writeln();
  if (best == null) {
    stdout.writeln(
      'No threshold avoids every wrong word. Wrong at the highest:',
    );
    results.last.wrongPhotos.forEach(stdout.writeln);
    exit(1);
  }
  if (best.correct == 0) {
    stdout.writeln(
      'Not enough data: no threshold names any photo correctly. '
      'Add more photos of objects in the lexicon.',
    );
    exit(1);
  }
  stdout.writeln(
    'Recommended threshold: ${best.threshold.toStringAsFixed(2)} '
    '(no wrong words, ${best.correct}/$targets named).',
  );
}

List<EvaluationSample> parseSamples(Map<String, Object?> json) {
  final samples = json['samples'] as List<Object?>;
  return [
    for (final raw in samples.cast<Map<String, Object?>>())
      EvaluationSample(
        photo: raw['photo'] as String,
        expected: raw['expected'] as String,
        detections: [
          for (final d
              in (raw['detections'] as List<Object?>)
                  .cast<Map<String, Object?>>())
            Detection(
              d['label'] as String,
              (d['score'] as num).toDouble(),
              _box(d['box'] as Map<String, Object?>),
            ),
        ],
      ),
  ];
}

BoundingBox _box(Map<String, Object?> b) => BoundingBox(
  top: (b['top'] as num).toDouble(),
  left: (b['left'] as num).toDouble(),
  bottom: (b['bottom'] as num).toDouble(),
  right: (b['right'] as num).toDouble(),
);
