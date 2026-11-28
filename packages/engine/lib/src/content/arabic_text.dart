/// Arabic text checks used by the content validator.
///
/// The engine never generates Arabic. These helpers only check that the
/// words a reviewer wrote are complete enough to be read aloud correctly.
library;

/// One problem found in an Arabic word, with the character index it refers to.
final class ArabicTextProblem {
  const ArabicTextProblem(this.index, this.message);

  /// Index into the checked string (UTF-16 code units).
  final int index;
  final String message;

  @override
  String toString() => 'at $index: $message';
}

/// Arabic letters, diacritics and the rules for full diacritization (تشكيل).
abstract final class ArabicText {
  static const int _fathatan = 0x064B;
  static const int _sukun = 0x0652;
  static const int _damma = 0x064F;
  static const int _kasra = 0x0650;
  static const int _shadda = 0x0651;
  static const int _superscriptAlef = 0x0670;

  static const int _alef = 0x0627;
  static const int _alefMadda = 0x0622;
  static const int _alefMaqsura = 0x0649;
  static const int _waw = 0x0648;
  static const int _yeh = 0x064A;
  static const int _lam = 0x0644;
  static const int _space = 0x0020;

  /// True for a base Arabic letter (hamza through yeh, without tatweel).
  static bool isLetter(int codeUnit) =>
      (codeUnit >= 0x0621 && codeUnit <= 0x063A) ||
      (codeUnit >= 0x0641 && codeUnit <= 0x064A);

  /// True for a harakah, tanween, shadda, sukun or superscript alef.
  static bool isDiacritic(int codeUnit) =>
      (codeUnit >= _fathatan && codeUnit <= _sukun) ||
      codeUnit == _superscriptAlef;

  /// Removes every diacritic, leaving the bare letters.
  static String stripDiacritics(String text) =>
      String.fromCharCodes(text.codeUnits.where((c) => !isDiacritic(c)));

  /// Checks that [text] is fully diacritized Arabic.
  ///
  /// [text] may hold several words separated by single spaces. Every letter
  /// must carry a mark except:
  /// - long-vowel letters: ا ى آ, و after ḍamma, ي after kasra;
  /// - the silent ل of a sun-letter الـ (the next letter carries shadda);
  /// - the last letter of a word (pausal form, وقف).
  ///
  /// Returns an empty list when the text is acceptable.
  static List<ArabicTextProblem> checkFullyDiacritized(String text) {
    final problems = <ArabicTextProblem>[];
    if (text.isEmpty) {
      return const [ArabicTextProblem(0, 'empty text')];
    }
    if (text.startsWith(' ') || text.endsWith(' ') || text.contains('  ')) {
      problems.add(
        const ArabicTextProblem(
          0,
          'words must be separated by single spaces, no padding',
        ),
      );
    }

    var wordStart = 0;
    for (final word in text.split(' ')) {
      if (word.isNotEmpty) {
        problems.addAll(_checkWord(word, wordStart));
      }
      wordStart += word.length + 1;
    }
    return problems;
  }

  static List<ArabicTextProblem> _checkWord(String word, int offset) {
    final problems = <ArabicTextProblem>[];
    final letters = <_Letter>[];

    final units = word.codeUnits;
    for (var i = 0; i < units.length; i++) {
      final c = units[i];
      if (isLetter(c)) {
        letters.add(_Letter(c, offset + i));
      } else if (isDiacritic(c)) {
        if (letters.isEmpty) {
          problems.add(
            ArabicTextProblem(offset + i, 'diacritic before any letter'),
          );
        } else {
          letters.last.marks.add(c);
        }
      } else if (c != _space) {
        problems.add(
          ArabicTextProblem(
            offset + i,
            'unexpected character U+${c.toRadixString(16).padLeft(4, '0')}',
          ),
        );
      }
    }

    for (var i = 0; i < letters.length; i++) {
      final letter = letters[i];
      final marks = letter.marks;

      if (marks.length > 2 ||
          (marks.length == 2 && !marks.contains(_shadda)) ||
          marks.toSet().length != marks.length) {
        problems.add(
          ArabicTextProblem(
            letter.index,
            'invalid mark combination on a letter',
          ),
        );
      }

      final isLast = i == letters.length - 1;
      if (marks.isNotEmpty || isLast) continue;

      final prev = i > 0 ? letters[i - 1] : null;
      final next = i + 1 < letters.length ? letters[i + 1] : null;
      final c = letter.codeUnit;

      final isLongVowelCarrier =
          c == _alef || c == _alefMadda || c == _alefMaqsura;
      final isMaddWaw =
          c == _waw && prev != null && prev.marks.contains(_damma);
      final isMaddYeh =
          c == _yeh && prev != null && prev.marks.contains(_kasra);
      final isSunLam =
          c == _lam &&
          i == 1 &&
          letters[0].codeUnit == _alef &&
          next != null &&
          next.marks.contains(_shadda);

      if (!(isLongVowelCarrier || isMaddWaw || isMaddYeh || isSunLam)) {
        problems.add(
          ArabicTextProblem(
            letter.index,
            'letter ${String.fromCharCode(c)} has no diacritic',
          ),
        );
      }
    }
    return problems;
  }

  /// True when [text] is one Arabic letter with no marks.
  static bool isSingleBareLetter(String text) =>
      text.length == 1 && isLetter(text.codeUnitAt(0));
}

class _Letter {
  _Letter(this.codeUnit, this.index);

  final int codeUnit;
  final int index;
  final List<int> marks = [];
}
