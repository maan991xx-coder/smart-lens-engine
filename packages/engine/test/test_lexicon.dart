import 'dart:convert';

import 'package:smart_lens_engine/smart_lens_engine.dart';

import 'fixtures.dart';

/// cup (approved, 3+), mug (approved, same word family test), book
/// (approved, 6+), cat (draft).
Lexicon testLexicon() => Lexicon.fromJsonString(
  jsonEncode(
    pack([
      entry(visionLabels: ['cup', 'mug']),
      entry(
        id: 'book',
        visionLabels: ['book'],
        arabic: 'كِتَاب',
        root: ['ك', 'ت', 'ب'],
        english: 'book',
        category: 'school',
        minAge: 6,
        audio: 'audio/ar/book.opus',
      ),
      entry(
        id: 'ball',
        visionLabels: ['sports ball'],
        arabic: 'كُرَة',
        root: ['ك', 'ر', 'و'],
        english: 'ball',
        category: 'toy',
        audio: 'audio/ar/ball.opus',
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
    ]),
  ),
);
