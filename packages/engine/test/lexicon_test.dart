import 'dart:convert';

import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

Lexicon load(List<Map<String, Object?>> entries) =>
    Lexicon.fromJsonString(jsonEncode(pack(entries)));

void main() {
  final lexicon = load([
    entry(),
    entry(
      id: 'book',
      visionLabels: ['book'],
      arabic: 'كِتَاب',
      root: ['ك', 'ت', 'ب'],
      relatedWords: ['كَاتِب'],
      english: 'book',
      category: 'school',
      minAge: 6,
      audio: 'audio/ar/book.opus',
    ),
    entry(
      id: 'cat',
      visionLabels: ['cat'],
      arabic: 'قِطَّة',
      root: ['ق', 'ط', 'ط'],
      english: 'cat',
      category: 'animal',
      audio: null,
      review: draftReview,
    ),
  ]);

  group('approvedForLabel (safety rule 1)', () {
    test('returns an approved entry for its label', () {
      expect(lexicon.approvedForLabel('cup', childAge: 3)?.arabic, 'كُوب');
    });

    test('returns null for an unknown label', () {
      expect(lexicon.approvedForLabel('giraffe', childAge: 5), isNull);
    });

    test('never serves a draft entry', () {
      expect(lexicon.approvedForLabel('cat', childAge: 10), isNull);
    });

    test('never serves a blocked label', () {
      for (final label in SafetyPolicy.blockedVisionLabels) {
        expect(lexicon.approvedForLabel(label, childAge: 10), isNull);
      }
    });

    test('respects the minimum age', () {
      expect(lexicon.approvedForLabel('book', childAge: 3), isNull);
      expect(lexicon.approvedForLabel('book', childAge: 6)?.id, 'book');
    });

    test('refuses ages under 3', () {
      expect(
        () => lexicon.approvedForLabel('cup', childAge: 2),
        throwsArgumentError,
      );
    });
  });

  test('approved lists only reviewed entries', () {
    expect(lexicon.approved.map((e) => e.id), ['cup', 'book']);
  });

  test('a pack with any issue is refused whole', () {
    final json = jsonEncode(pack([entry(), entry(id: 'bad', arabic: 'كوب')]));
    expect(
      () => Lexicon.fromJsonString(json),
      throwsA(isA<ContentPackException>()),
    );
  });

  test('non-JSON input is refused', () {
    expect(() => Lexicon.fromJsonString('not json'), throwsFormatException);
  });

  test('loaded entries cannot be modified', () {
    expect(() => lexicon.entries.clear(), throwsUnsupportedError);
    expect(
      () => lexicon.entries.first.visionLabels.add('x'),
      throwsUnsupportedError,
    );
  });
}
