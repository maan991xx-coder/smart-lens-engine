import 'dart:math';

import '../content/lexicon_entry.dart';
import '../safety/safety_policy.dart';

/// Picks the next object for the "let's look for…" game after a word.
///
/// Only things a child can find and safely point at around the house: no
/// animals or vehicles that may not be there, no people, nothing sharp.
abstract final class WordQuest {
  static const Set<Category> findable = {
    Category.household,
    Category.furniture,
    Category.food,
    Category.toy,
    Category.school,
    Category.clothing,
  };

  /// A random entry from [candidates] other than [exclude], or null.
  static LexiconEntry? pick(
    Iterable<LexiconEntry> candidates, {
    required int childAge,
    String? exclude,
    Random? random,
  }) {
    final options = [
      for (final e in candidates)
        if (e.id != exclude &&
            findable.contains(e.category) &&
            childAge >= e.minAge &&
            !e.visionLabels.any(SafetyPolicy.cautionVisionLabels.contains))
          e,
    ];
    if (options.isEmpty) return null;
    return options[(random ?? Random()).nextInt(options.length)];
  }
}
