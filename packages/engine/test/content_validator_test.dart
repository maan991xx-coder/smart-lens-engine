import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

List<String> issuePaths(Object? json) =>
    ContentValidator.validate(json).issues.map((i) => i.path).toList();

void main() {
  test('a well-formed approved entry is valid', () {
    final result = ContentValidator.validate(pack([entry()]));
    expect(result.issues, isEmpty);
    expect(result.entries.single.id, 'cup');
    expect(result.entries.single.root, ['ك', 'و', 'ب']);
  });

  group('pack level', () {
    test('rejects non-objects', () {
      expect(ContentValidator.validate([]).isValid, isFalse);
      expect(ContentValidator.validate(null).isValid, isFalse);
    });

    test('rejects a wrong schema version, language or pack id', () {
      final json = pack([entry()])
        ..['schemaVersion'] = 2
        ..['language'] = 'en'
        ..['packId'] = 'Bad Id';
      expect(
        issuePaths(json),
        containsAll(['schemaVersion', 'language', 'packId']),
      );
    });

    test('rejects an empty pack and unknown keys', () {
      expect(issuePaths(pack([])), contains('entries'));
      expect(issuePaths(pack([entry()])..['extra'] = 1), contains(r'$.extra'));
    });
  });

  group('entry fields', () {
    test('rejects missing diacritics', () {
      expect(
        issuePaths(pack([entry(arabic: 'كوب')])),
        contains('entries[0].arabic'),
      );
    });

    test('rejects undiacritized related words', () {
      expect(
        issuePaths(
          pack([
            entry(relatedWords: ['كوب']),
          ]),
        ),
        contains('entries[0].relatedWords[0]'),
      );
    });

    test('rejects related words without a root', () {
      expect(
        issuePaths(
          pack([
            entry(root: null, relatedWords: ['كُوب']),
          ]),
        ),
        contains('entries[0].relatedWords'),
      );
    });

    test('rejects malformed roots', () {
      for (final root in [
        ['ك', 'و'],
        ['ك', 'و', 'ب', 'ب', 'ب'],
        ['كو', 'ب', 'ب'],
        ['كَ', 'و', 'ب'],
        ['k', 'w', 'b'],
      ]) {
        expect(
          issuePaths(pack([entry(root: root)])),
          contains('entries[0].root'),
          reason: '$root',
        );
      }
    });

    test('accepts an absent root for loanwords', () {
      expect(
        ContentValidator.validate(pack([entry(root: null)])).isValid,
        isTrue,
      );
    });

    test('rejects unknown categories and ages', () {
      expect(
        issuePaths(pack([entry(category: 'weapon')])),
        contains('entries[0].category'),
      );
      expect(
        issuePaths(pack([entry(minAge: 2)])),
        contains('entries[0].minAge'),
      );
      expect(
        issuePaths(pack([entry(minAge: 4)])),
        contains('entries[0].minAge'),
      );
    });

    test('rejects bad ids, english words and audio paths', () {
      expect(issuePaths(pack([entry(id: 'Cup!')])), contains('entries[0].id'));
      expect(
        issuePaths(pack([entry(english: 'كوب')])),
        contains('entries[0].english'),
      );
      expect(
        issuePaths(pack([entry(audio: '../../etc/passwd')])),
        contains('entries[0].audio'),
      );
      expect(
        issuePaths(pack([entry(audio: 'https://x.com/a.opus')])),
        contains('entries[0].audio'),
      );
    });

    test('rejects unknown keys inside an entry', () {
      expect(
        issuePaths(pack([entry()..['prompt'] = 'say anything'])),
        contains('entries[0].prompt'),
      );
    });
  });

  group('safety', () {
    for (final label in ['gun', 'cigarette', 'syringe', 'pill']) {
      test('rejects the blocked label "$label"', () {
        final result = ContentValidator.validate(
          pack([
            entry(visionLabels: [label]),
          ]),
        );
        expect(result.isValid, isFalse);
        expect(result.entries, isEmpty);
      });
    }

    test('people and sharp objects may be named', () {
      for (final label in ['person', 'knife', 'scissors']) {
        expect(
          ContentValidator.validate(
            pack([
              entry(visionLabels: [label]),
            ]),
          ).isValid,
          isTrue,
          reason: label,
        );
      }
    });

    group('sentences', () {
      Map<String, Object?> withSentences(List<Object?> sentences) =>
          entry()..['sentences'] = sentences;

      test('accepts diacritized sentences that use the word', () {
        final result = ContentValidator.validate(
          pack([
            withSentences([
              {
                'arabic': 'نَشْرَبُ الْحَلِيبَ فِي الْكُوبِ',
                'audio': 'audio/ar/cup_s1.opus',
              },
            ]),
          ]),
        );
        expect(result.issues, isEmpty);
        expect(
          result.entries.single.sentences.single.audio,
          'audio/ar/cup_s1.opus',
        );
      });

      test('rejects a sentence without the word', () {
        expect(
          issuePaths(
            pack([
              withSentences([
                {'arabic': 'نَشْرَبُ الْحَلِيبَ', 'audio': 'audio/ar/x.opus'},
              ]),
            ]),
          ),
          contains('entries[0].sentences[0].arabic'),
        );
      });

      test('rejects a sentence missing diacritics', () {
        expect(
          issuePaths(
            pack([
              withSentences([
                {'arabic': 'نشرب الحليب في الكوب', 'audio': 'audio/ar/x.opus'},
              ]),
            ]),
          ),
          contains('entries[0].sentences[0].arabic'),
        );
      });

      test('an approved entry needs a recording of every sentence', () {
        expect(
          issuePaths(
            pack([
              withSentences([
                {'arabic': 'الْكُوبُ عَلَى الطَّاوِلَةِ'},
              ]),
            ]),
          ),
          contains('entries[0].sentences'),
        );
      });

      test('at most three sentences', () {
        const one = {
          'arabic': 'الْكُوبُ عَلَى الطَّاوِلَةِ',
          'audio': 'audio/ar/x.opus',
        };
        expect(
          issuePaths(
            pack([
              withSentences([one, one, one, one]),
            ]),
          ),
          contains('entries[0].sentences'),
        );
      });
    });

    test('rejects a missing or unknown gender', () {
      expect(
        issuePaths(pack([entry()..remove('gender')])),
        contains('entries[0].gender'),
      );
      expect(
        issuePaths(pack([entry(gender: 'x')])),
        contains('entries[0].gender'),
      );
    });

    test('every blocked label is rejected', () {
      for (final label in SafetyPolicy.blockedVisionLabels) {
        expect(
          ContentValidator.validate(
            pack([
              entry(visionLabels: [label]),
            ]),
          ).isValid,
          isFalse,
          reason: label,
        );
      }
    });

    test('rejects a vision label claimed by two entries', () {
      final result = ContentValidator.validate(
        pack([
          entry(),
          entry(id: 'mug', english: 'mug', audio: 'audio/ar/mug.opus'),
        ]),
      );
      expect(
        result.issues.map((i) => i.path),
        contains('entries[1].visionLabels'),
      );
    });

    test('rejects duplicate ids', () {
      final result = ContentValidator.validate(
        pack([
          entry(),
          entry(visionLabels: ['mug']),
        ]),
      );
      expect(result.issues.map((i) => i.path), contains('entries[1].id'));
    });
  });

  group('review', () {
    test('a draft entry is valid without reviewer, date or audio', () {
      final result = ContentValidator.validate(
        pack([entry(review: draftReview, audio: null)]),
      );
      expect(result.isValid, isTrue);
      expect(result.entries.single.review.isApproved, isFalse);
    });

    test('an approved entry must name a reviewer and a date', () {
      final paths = issuePaths(
        pack([
          entry(review: {'status': 'approved'}),
        ]),
      );
      expect(
        paths,
        containsAll(['entries[0].review.reviewer', 'entries[0].review.date']),
      );
    });

    test('an approved entry must have audio', () {
      expect(
        issuePaths(pack([entry(audio: null)])),
        contains('entries[0].audio'),
      );
    });

    test('rejects impossible dates and unknown statuses', () {
      expect(
        issuePaths(
          pack([
            entry(
              review: {
                'status': 'approved',
                'reviewer': 'R',
                'date': '2026-02-30',
              },
            ),
          ]),
        ),
        contains('entries[0].review.date'),
      );
      expect(
        issuePaths(
          pack([
            entry(review: {'status': 'ok'}),
          ]),
        ),
        contains('entries[0].review.status'),
      );
    });
  });
}
