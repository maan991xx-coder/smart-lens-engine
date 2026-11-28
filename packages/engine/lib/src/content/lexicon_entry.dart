/// Kinds of object a lexicon entry can describe. A closed set: a pack that
/// uses any other category is rejected.
enum Category {
  animal,
  food,
  household,
  furniture,
  toy,
  vehicle,
  nature,
  school,
  clothing,
  people;

  static Category? tryParse(String value) {
    for (final c in Category.values) {
      if (c.name == value) return c;
    }
    return null;
  }
}

/// Grammatical gender of the word, so the device says «هَذَا» or «هَذِهِ»
/// before it.
enum Gender {
  masculine('m'),
  feminine('f');

  const Gender(this.code);

  /// How the content pack writes it.
  final String code;

  static Gender? tryParse(String value) {
    for (final g in Gender.values) {
      if (g.code == value) return g;
    }
    return null;
  }
}

/// Whether a human Arabic reviewer has approved an entry.
enum ReviewStatus {
  /// Written but not reviewed. Never shown to a child.
  draft,

  /// Approved by a named reviewer. The only status the engine serves.
  approved;

  static ReviewStatus? tryParse(String value) {
    for (final s in ReviewStatus.values) {
      if (s.name == value) return s;
    }
    return null;
  }
}

/// Who approved an entry, and when.
final class Review {
  const Review({required this.status, this.reviewer, this.date});

  final ReviewStatus status;
  final String? reviewer;

  /// ISO date, `YYYY-MM-DD`.
  final String? date;

  bool get isApproved => status == ReviewStatus.approved;
}

/// A short example sentence that uses the word, said after naming it.
final class Sentence {
  const Sentence({required this.arabic, this.audio});

  /// Fully diacritized, for example «السَّيَّارَةُ تَسِيرُ فِي الشَّارِعِ».
  final String arabic;

  /// The recording. Required once the entry is approved.
  final String? audio;
}

/// One word the device can teach. Instances only come out of
/// `ContentValidator`, so every field has already been checked.
final class LexiconEntry {
  const LexiconEntry({
    required this.id,
    required this.visionLabels,
    required this.arabic,
    required this.root,
    required this.relatedWords,
    this.sentences = const [],
    required this.english,
    required this.gender,
    required this.category,
    required this.minAge,
    required this.audio,
    required this.review,
  });

  /// Stable slug, for example `cup`. Progress is stored against this id.
  final String id;

  /// Labels from the vision model that mean this object.
  final List<String> visionLabels;

  /// The word, fully diacritized, for example `كُوب`.
  final String arabic;

  /// Root letters, for example `['ك', 'و', 'ب']`. Null for loanwords.
  final List<String>? root;

  /// Fully diacritized words from the same root, shown from age 6.
  final List<String> relatedWords;

  /// Up to three example sentences, said after the word.
  final List<Sentence> sentences;

  final String english;

  /// Decides «هَذَا» or «هَذِهِ» before the word.
  final Gender gender;

  final Category category;

  /// Youngest age this entry is shown to. 3 or 6.
  final int minAge;

  /// Path of the recorded pronunciation inside the pack, for example
  /// `audio/ar/cup.opus`. Null until the recording exists.
  final String? audio;

  final Review review;
}
