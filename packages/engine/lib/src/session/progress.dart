/// A child's progress on one word (safety rule 5): the entry id, how many
/// times they tried, and stars. Nothing else exists to be stored: no name,
/// no image, no voice.
final class WordProgress {
  const WordProgress({
    required this.entryId,
    required this.attempts,
    required this.stars,
  });

  final String entryId;
  final int attempts;

  /// One star each time the child repeated the word, at most 3.
  final int stars;

  static const int maxStars = 3;

  WordProgress record({required bool repeated}) => WordProgress(
    entryId: entryId,
    attempts: attempts + 1,
    stars: repeated && stars < maxStars ? stars + 1 : stars,
  );
}

/// Where progress lives. The app stores it on the device only.
abstract interface class ProgressStore {
  Future<WordProgress?> load(String entryId);
  Future<void> save(WordProgress progress);
}

/// Keeps progress in memory. For tests and for a session with no storage.
final class InMemoryProgressStore implements ProgressStore {
  final Map<String, WordProgress> _byId = {};

  @override
  Future<WordProgress?> load(String entryId) async => _byId[entryId];

  @override
  Future<void> save(WordProgress progress) async {
    _byId[progress.entryId] = progress;
  }

  /// Everything stored, for tests and a parent view.
  Map<String, WordProgress> get all => Map.unmodifiable(_byId);
}
