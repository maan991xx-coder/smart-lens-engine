import 'dart:math';

import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'test_lexicon.dart';

void main() {
  test('never picks the word just taught', () {
    for (var i = 0; i < 20; i++) {
      final next = WordQuest.pick(
        testLexicon().approved,
        childAge: 4,
        exclude: 'cup',
        random: Random(i),
      );
      expect(next?.id, 'ball');
    }
  });

  test('respects the child\'s age', () {
    final ids = {
      for (var i = 0; i < 30; i++)
        WordQuest.pick(
          testLexicon().approved,
          childAge: 7,
          random: Random(i),
        )?.id,
    };
    expect(ids, containsAll(['cup', 'ball', 'book']));
    final young = {
      for (var i = 0; i < 30; i++)
        WordQuest.pick(
          testLexicon().approved,
          childAge: 4,
          random: Random(i),
        )?.id,
    };
    expect(young, isNot(contains('book')));
  });

  test('never sends a child to look for people or sharp things', () {
    expect(WordQuest.pick(sharpLexicon().approved, childAge: 4), isNull);
  });
}
