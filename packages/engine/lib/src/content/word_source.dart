import 'lexicon_entry.dart';

/// Where the safety gate looks up words.
///
/// On a child's device this is always the `Lexicon`, which serves only
/// reviewed entries; `TutorSession` accepts nothing else. Offline evaluation
/// tools may supply another source (see `package:smart_lens_engine/evaluation.dart`).
abstract interface class WordSource {
  /// The entry to say for [visionLabel], or null to stay silent.
  LexiconEntry? approvedForLabel(String visionLabel, {required int childAge});
}
