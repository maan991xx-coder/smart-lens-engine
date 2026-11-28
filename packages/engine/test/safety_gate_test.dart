import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'test_lexicon.dart';

void main() {
  final lexicon = testLexicon();
  final gate = SafetyGate(lexicon, TutorConfig(childAge: 4));

  RetryReason? reasonFor(List<Recognition> recs) => switch (gate.decide(recs)) {
    SayRetry(:final reason) => reason,
    SayWord() => null,
  };

  test('names a confident, approved, age-appropriate object', () {
    final decision = gate.decide([const Recognition('cup', 0.93)]);
    expect(decision, isA<SayWord>());
    expect((decision as SayWord).entry.id, 'cup');
  });

  test('the best guess wins whatever the input order', () {
    final decision = gate.decide([
      const Recognition('sports ball', 0.1),
      const Recognition('cup', 0.9),
    ]);
    expect((decision as SayWord).entry.id, 'cup');
  });

  test('says nothing when nothing is seen', () {
    expect(reasonFor([]), RetryReason.nothingSeen);
  });

  test('says nothing below the confidence threshold', () {
    expect(
      reasonFor([const Recognition('cup', 0.64)]),
      RetryReason.lowConfidence,
    );
  });

  test('says nothing when the best two guesses are close', () {
    expect(
      reasonFor([
        const Recognition('cup', 0.85),
        const Recognition('sports ball', 0.75),
      ]),
      RetryReason.ambiguous,
    );
  });

  test('two labels for the same word are not ambiguous', () {
    final decision = gate.decide([
      const Recognition('cup', 0.85),
      const Recognition('mug', 0.80),
    ]);
    expect((decision as SayWord).entry.id, 'cup');
  });

  test('a blocked object in view stops the turn, even beside a safe one', () {
    expect(
      reasonFor([
        const Recognition('cup', 0.95),
        const Recognition('gun', 0.25),
      ]),
      RetryReason.blockedInView,
    );
    expect(
      reasonFor([const Recognition('cigarette', 0.99)]),
      RetryReason.blockedInView,
    );
  });

  test('a sharp object is named with the caution flag', () {
    final sharp = SafetyGate(
      sharpLexicon(),
      TutorConfig(childAge: 4),
    ).decide([const Recognition('scissors', 0.9)]);
    expect((sharp as SayWord).entry.id, 'scissors');
    expect(sharp.caution, isTrue);
    final cup = gate.decide([const Recognition('cup', 0.9)]) as SayWord;
    expect(cup.caution, isFalse);
  });

  test('a person is named like any other approved word', () {
    final decision = SafetyGate(
      sharpLexicon(),
      TutorConfig(childAge: 4),
    ).decide([const Recognition('person', 0.9)]);
    expect((decision as SayWord).entry.arabic, 'إِنْسَان');
  });

  test(
    'a faint blocked guess under the alert level does not stop the turn',
    () {
      final decision = gate.decide([
        const Recognition('cup', 0.95),
        const Recognition('gun', 0.05),
      ]);
      expect(decision, isA<SayWord>());
    },
  );

  test('unknown, draft and too-old entries are not named', () {
    expect(
      reasonFor([const Recognition('giraffe', 0.99)]),
      RetryReason.notInLexicon,
    );
    expect(
      reasonFor([const Recognition('cat', 0.99)]),
      RetryReason.notInLexicon,
    );
    expect(
      reasonFor([const Recognition('book', 0.99)]),
      RetryReason.notInLexicon,
    );
  });

  test('an older child gets the 6+ entry', () {
    final older = SafetyGate(lexicon, TutorConfig(childAge: 7));
    expect(older.decide([const Recognition('book', 0.99)]), isA<SayWord>());
  });

  group('TutorConfig refuses looser limits', () {
    test('confidence below the floor', () {
      expect(
        () => TutorConfig(childAge: 4, confidenceThreshold: 0.5),
        throwsArgumentError,
      );
    });
    test('margin below the floor', () {
      expect(
        () => TutorConfig(childAge: 4, ambiguityMargin: 0.05),
        throwsArgumentError,
      );
    });
    test('sessions longer than the maximum', () {
      expect(
        () => TutorConfig(childAge: 4, sessionLength: const Duration(hours: 1)),
        throwsArgumentError,
      );
    });
    test('ages outside 3 to 12', () {
      expect(() => TutorConfig(childAge: 2), throwsArgumentError);
      expect(() => TutorConfig(childAge: 13), throwsArgumentError);
    });
    test('listen timeouts out of range', () {
      expect(
        () => TutorConfig(childAge: 4, listenTimeout: Duration.zero),
        throwsArgumentError,
      );
      expect(
        () => TutorConfig(
          childAge: 4,
          listenTimeout: const Duration(seconds: 30),
        ),
        throwsArgumentError,
      );
    });
    test('a stricter config is allowed', () {
      expect(
        TutorConfig(
          childAge: 4,
          confidenceThreshold: 0.95,
          ambiguityMargin: 0.3,
        ).confidenceThreshold,
        0.95,
      );
    });
  });
}
