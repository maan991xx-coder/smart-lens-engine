import 'dart:math';

/// What a phrase is for. The session picks one phrase of the right kind
/// each time, so the child does not hear the same sentence over and over.
enum PhraseKind {
  /// «هَذَا» before a masculine word.
  thisMasculine,

  /// «هَذِهِ» before a feminine word.
  thisFeminine,

  /// Invites the child to say the word, before listening.
  repeatInvite,

  /// The child said the word back.
  praise,

  /// The child stayed quiet: say it again together, warmly, never "wrong".
  sayItTogether,

  /// The model is not sure yet: guide the child to come closer or hold
  /// still. Keeps the child on the same object instead of sending them away.
  lookCloser,

  /// A real object the device has no reviewed word for yet. Honest and warm.
  notLearnedYet,

  /// Always follows the name of a sharp object.
  caution,

  /// Something blocked (rule 2) is in view: move on gently.
  findSomething,

  /// After a word: a little game, look for this next object. The word
  /// follows, and the screen shows its picture.
  questInvite,

  /// The child found the object they were looking for. The word follows.
  foundIt,

  /// The session time limit is reached.
  timeForBreak,
}

/// The only sentences the device says besides lexicon words (safety rules 1
/// and 6). Fixed in code, fully diacritized, gender-neutral (they say "we"
/// or speak about the object, never "you" in a male or female form), and
/// never negative. Their recordings ship with the content pack.
enum SafePhrase {
  thisMasculine(PhraseKind.thisMasculine, 'هَذَا', 'this_m'),
  thisFeminine(PhraseKind.thisFeminine, 'هَذِهِ', 'this_f'),

  repeatTogether(
    PhraseKind.repeatInvite,
    'هَيَّا نُكَرِّرُهَا مَعًا',
    'repeat_together',
  ),
  whoSaysIt(PhraseKind.repeatInvite, 'مَنْ يَقُولُهَا مَعِي', 'who_says_it'),
  loudVoice(PhraseKind.repeatInvite, 'هَيَّا بِصَوْتٍ جَمِيلٍ', 'loud_voice'),

  wonderful(PhraseKind.praise, 'رَائِعٌ', 'wonderful'),
  greatWork(PhraseKind.praise, 'عَمَلٌ رَائِعٌ', 'great_work'),
  excellent(PhraseKind.praise, 'مُمْتَازٌ', 'excellent'),
  beautifulVoice(PhraseKind.praise, 'صَوْتٌ جَمِيلٌ جِدًّا', 'beautiful_voice'),
  weLearned(PhraseKind.praise, 'تَعَلَّمْنَا كَلِمَةً جَدِيدَةً', 'we_learned'),

  sayItTogether(
    PhraseKind.sayItTogether,
    'هَيَّا نَقُولُهَا مَعًا',
    'say_it_together',
  ),
  onceMore(PhraseKind.sayItTogether, 'مَرَّةً أُخْرَى مَعًا', 'once_more'),

  comeCloser(
    PhraseKind.lookCloser,
    'هَيَّا نَقْتَرِبُ قَلِيلًا',
    'come_closer',
  ),
  whatIsIt(
    PhraseKind.lookCloser,
    'مَا هَذَا يَا تُرَى هَيَّا نَنْظُرُ مِنْ قَرِيبٍ',
    'what_is_it',
  ),
  holdStill(
    PhraseKind.lookCloser,
    'هَيَّا نُثَبِّتُ الْعَدَسَةَ قَلِيلًا',
    'hold_still',
  ),

  learnSoon(
    PhraseKind.notLearnedYet,
    'شَيْءٌ جَمِيلٌ سَنَتَعَلَّمُ اسْمَهُ قَرِيبًا',
    'learn_soon',
  ),
  newToMe(
    PhraseKind.notLearnedYet,
    'مَا أَجْمَلَهُ هَذَا جَدِيدٌ عَلَيَّ',
    'new_to_me',
  ),

  sharp(
    PhraseKind.caution,
    'اِنْتِبَاهٌ هَذَا شَيْءٌ حَادٌّ نَتْرُكُهُ لِلْكِبَارِ',
    'sharp',
  ),

  somethingToLearn(
    PhraseKind.findSomething,
    'هَيَّا نَبْحَثُ عَنْ شَيْءٍ نَتَعَلَّمُهُ مَعًا',
    'something_to_learn',
  ),

  lookFor(PhraseKind.questInvite, 'هَيَّا نَبْحَثُ عَنْ', 'look_for'),
  whoFinds(PhraseKind.questInvite, 'مَنْ يَجِدُ لَنَا', 'who_finds'),

  foundIt(PhraseKind.foundIt, 'يَا سَلَامُ وَجَدْنَا', 'found_it'),
  foundAtLast(PhraseKind.foundIt, 'أَخِيرًا وَجَدْنَا', 'found_at_last'),

  timeForBreak(PhraseKind.timeForBreak, 'وَقْتُ الرَّاحَةِ', 'time_for_break'),
  didWellToday(
    PhraseKind.timeForBreak,
    'أَحْسَنَّا الْيَوْمَ وَقْتُ الرَّاحَةِ',
    'did_well_today',
  );

  const SafePhrase(this.kind, this.arabic, this._slug);

  final PhraseKind kind;

  /// What the screen shows.
  final String arabic;

  final String _slug;

  /// The recording to play.
  String get audio => 'audio/ar/phrase_$_slug.opus';

  /// Every phrase of [kind].
  static List<SafePhrase> of(PhraseKind kind) => [
    for (final p in values)
      if (p.kind == kind) p,
  ];
}

/// Picks a phrase of a kind, never the same one twice in a row.
final class PhrasePicker {
  PhrasePicker({Random? random}) : _random = random ?? Random();

  final Random _random;
  final Map<PhraseKind, SafePhrase> _last = {};

  SafePhrase next(PhraseKind kind) {
    final options = SafePhrase.of(kind);
    final fresh = options.length > 1
        ? options.where((p) => p != _last[kind]).toList()
        : options;
    final pick = fresh[_random.nextInt(fresh.length)];
    _last[kind] = pick;
    return pick;
  }
}
