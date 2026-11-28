import 'dart:convert';

import '../safety/safety_policy.dart';
import 'content_validator.dart';
import 'lexicon_entry.dart';
import 'word_source.dart';

/// Thrown when a content pack fails validation. The pack is refused whole.
final class ContentPackException implements Exception {
  const ContentPackException(this.issues);

  final List<ContentIssue> issues;

  @override
  String toString() =>
      'ContentPackException: ${issues.length} issue(s)\n${issues.join('\n')}';
}

/// The reviewed words a device may say. Safety rule 1: this is the only
/// source of anything the child hears or sees.
final class Lexicon implements WordSource {
  Lexicon._(this.packId, List<LexiconEntry> entries)
    : entries = List.unmodifiable(entries),
      _byLabel = {
        for (final e in entries)
          for (final label in e.visionLabels) label: e,
      };

  /// Loads a pack from its JSON text. Throws [ContentPackException] if the
  /// pack has any issue at all, and [FormatException] if it is not JSON.
  factory Lexicon.fromJsonString(String source) {
    final result = ContentValidator.validate(jsonDecode(source));
    if (!result.isValid) throw ContentPackException(result.issues);
    return Lexicon._(result.packId!, result.entries);
  }

  final String packId;
  final List<LexiconEntry> entries;
  final Map<String, LexiconEntry> _byLabel;

  /// Entries a reviewer approved. Drafts are kept for tooling only.
  Iterable<LexiconEntry> get approved =>
      entries.where((e) => e.review.isApproved);

  /// The entry the device may say for [visionLabel], or null.
  ///
  /// Null means "say the fixed retry phrase": the label is unknown, blocked,
  /// not yet approved by a reviewer, or meant for an older child.
  @override
  LexiconEntry? approvedForLabel(String visionLabel, {required int childAge}) {
    if (childAge < SafetyPolicy.minimumChildAge) {
      throw ArgumentError.value(
        childAge,
        'childAge',
        'must be at least ${SafetyPolicy.minimumChildAge}',
      );
    }
    if (SafetyPolicy.blockedVisionLabels.contains(visionLabel)) return null;
    final entry = _byLabel[visionLabel];
    if (entry == null || !entry.review.isApproved) return null;
    if (childAge < entry.minAge) return null;
    return entry;
  }
}
