import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

void main() {
  group('ArabicText.checkFullyDiacritized accepts', () {
    for (final word in [
      'كُوب', // و after ḍamma is a long vowel
      'كِتَاب', // ا is a long vowel
      'فِيل', // ي after kasra is a long vowel
      'قِطَّة', // shadda + fatha
      'دُبّ', // shadda on the last letter
      'مَزْهَرِيَّة', // shadda + fatha on ي
      'الشَّمْس', // sun-letter لام stays bare
      'الْقَمَر', // moon-letter لام carries sukun
      'وِعَاء', // bare final hamza (pausal form)
      'فُرْشَاة أَسْنَان', // two words
      'كِتَابًا', // tanween fath
    ]) {
      test(word, () {
        expect(ArabicText.checkFullyDiacritized(word), isEmpty);
      });
    }
  });

  group('ArabicText.checkFullyDiacritized rejects', () {
    test('a word with no diacritics', () {
      expect(ArabicText.checkFullyDiacritized('كتاب'), isNotEmpty);
    });

    test('one missing mark in the middle', () {
      final problems = ArabicText.checkFullyDiacritized(
        'كِتَاب'.replaceFirst('َ', ''),
      );
      expect(problems, hasLength(1));
      expect(problems.single.message, contains('ت'));
    });

    test('و without a preceding ḍamma', () {
      expect(ArabicText.checkFullyDiacritized('كَوب'), isNotEmpty);
    });

    test('a bare لام before a letter without shadda', () {
      expect(ArabicText.checkFullyDiacritized('القَمَر'), isNotEmpty);
    });

    test('Latin letters', () {
      expect(ArabicText.checkFullyDiacritized('كُوب cup'), isNotEmpty);
    });

    test('digits and punctuation', () {
      expect(ArabicText.checkFullyDiacritized('كُوب!'), isNotEmpty);
      expect(ArabicText.checkFullyDiacritized('كُوب٣'), isNotEmpty);
    });

    test('tatweel', () {
      expect(ArabicText.checkFullyDiacritized('كُـوب'), isNotEmpty);
    });

    test('two vowels on one letter', () {
      expect(ArabicText.checkFullyDiacritized('كُِوب'), isNotEmpty);
    });

    test('a diacritic before any letter', () {
      expect(ArabicText.checkFullyDiacritized('َكُوب'), isNotEmpty);
    });

    test('empty text and stray spaces', () {
      expect(ArabicText.checkFullyDiacritized(''), isNotEmpty);
      expect(ArabicText.checkFullyDiacritized(' كُوب'), isNotEmpty);
      expect(
        ArabicText.checkFullyDiacritized('فُرْشَاة  أَسْنَان'),
        isNotEmpty,
      );
    });
  });

  test('stripDiacritics leaves only the letters', () {
    expect(ArabicText.stripDiacritics('مَزْهَرِيَّة'), 'مزهرية');
  });

  test('isSingleBareLetter', () {
    expect(ArabicText.isSingleBareLetter('ك'), isTrue);
    expect(ArabicText.isSingleBareLetter('كَ'), isFalse);
    expect(ArabicText.isSingleBareLetter('k'), isFalse);
    expect(ArabicText.isSingleBareLetter('كت'), isFalse);
  });
}
