/// The only sentences the device says besides lexicon words (safety rules 1
/// and 6). Fixed in code, fully diacritized, gender-neutral, and never
/// negative. Their recordings ship with the content pack.
enum SafePhrase {
  /// Nothing safe to say about what the camera sees.
  tryAnother(
    'هَيَّا نُجَرِّبُ شَيْئًا آخَرَ',
    'audio/ar/phrase_try_another.opus',
  ),

  /// The child stayed silent: say the word again together, never "wrong".
  sayItTogether(
    'هَيَّا نَقُولُهَا مَعًا',
    'audio/ar/phrase_say_it_together.opus',
  ),

  /// The child repeated the word.
  wellDone('عَمَلٌ رَائِعٌ', 'audio/ar/phrase_well_done.opus'),

  /// The session time limit is reached.
  timeForBreak('وَقْتُ الرَّاحَةِ', 'audio/ar/phrase_time_for_break.opus');

  const SafePhrase(this.arabic, this.audio);

  /// What the screen shows.
  final String arabic;

  /// The recording to play.
  final String audio;
}
