import 'dart:math';

import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

void main() {
  for (final phrase in SafePhrase.values) {
    test('${phrase.name} is fully diacritized Arabic', () {
      expect(ArabicText.checkFullyDiacritized(phrase.arabic), isEmpty);
    });

    test('${phrase.name} has a pack audio path', () {
      expect(phrase.audio, matches(RegExp(r'^audio/ar/phrase_[a-z_]+\.opus$')));
    });
  }

  test('audio paths are unique', () {
    final paths = SafePhrase.values.map((p) => p.audio);
    expect(paths.toSet(), hasLength(paths.length));
  });

  test('every kind has at least one phrase', () {
    for (final kind in PhraseKind.values) {
      expect(SafePhrase.of(kind), isNotEmpty, reason: kind.name);
    }
  });

  test('kinds the child hears often have several phrases', () {
    for (final kind in [
      PhraseKind.repeatInvite,
      PhraseKind.praise,
      PhraseKind.sayItTogether,
      PhraseKind.lookCloser,
      PhraseKind.notLearnedYet,
    ]) {
      expect(SafePhrase.of(kind).length, greaterThan(1), reason: kind.name);
    }
  });

  test('never says the old "try another" phrase', () {
    // The owner's rule: never push the child away from what they are
    // looking at.
    for (final p in SafePhrase.values) {
      expect(p.arabic, isNot(contains('آخَرَ')));
    }
  });

  test('the picker never repeats a phrase twice in a row', () {
    final picker = PhrasePicker(random: Random(1));
    var last = picker.next(PhraseKind.praise);
    for (var i = 0; i < 50; i++) {
      final next = picker.next(PhraseKind.praise);
      expect(next, isNot(last));
      expect(next.kind, PhraseKind.praise);
      last = next;
    }
  });

  test('a kind with one phrase always gets it', () {
    final picker = PhrasePicker(random: Random(1));
    expect(picker.next(PhraseKind.caution), SafePhrase.sharp);
    expect(picker.next(PhraseKind.caution), SafePhrase.sharp);
  });
}
