import 'dart:convert';

import 'package:smart_lens_engine/smart_lens_engine.dart';

import 'fixtures.dart';

/// person and scissors (approved), for the people and caution rules.
Lexicon sharpLexicon() => Lexicon.fromJsonString(
  jsonEncode(
    pack([
      entry(
        id: 'person',
        visionLabels: ['person'],
        arabic: 'إِنْسَان',
        root: ['أ', 'ن', 'س'],
        english: 'person',
        category: 'people',
        audio: 'audio/ar/person.opus',
      ),
      entry(
        id: 'scissors',
        visionLabels: ['scissors'],
        arabic: 'مِقَصّ',
        root: ['ق', 'ص', 'ص'],
        english: 'scissors',
        category: 'school',
        audio: 'audio/ar/scissors.opus',
      ),
    ]),
  ),
);

/// car (approved) with two example sentences.
Lexicon sentenceLexicon() => Lexicon.fromJsonString(
  jsonEncode(
    pack([
      entry(
          id: 'car',
          visionLabels: ['car'],
          arabic: 'سَيَّارَة',
          root: ['س', 'ي', 'ر'],
          english: 'car',
          gender: 'f',
          category: 'vehicle',
          audio: 'audio/ar/car.opus',
        )
        ..['sentences'] = [
          {
            'arabic': 'السَّيَّارَةُ تَسِيرُ فِي الشَّارِعِ',
            'audio': 'audio/ar/car_s1.opus',
          },
          {
            'arabic': 'نَرْكَبُ السَّيَّارَةَ مَعَ أَهْلِنَا',
            'audio': 'audio/ar/car_s2.opus',
          },
        ],
    ]),
  ),
);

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
        gender: 'f',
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
