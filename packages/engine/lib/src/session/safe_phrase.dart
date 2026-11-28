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

  // Short vocal expressions. They add warmth around the lines above and
  // never replace them.

  /// A happy sound before praise, or when the child finds the object.
  cheer,

  /// Surprise and wonder before naming an object, to catch attention.
  wonder,

  /// A thinking sound while the device is still not sure.
  thinking,

  /// Moves on to the next part, such as the look-for game.
  transition,

  /// A playful "no no" said only before the caution about a sharp object, never about the child.
  playfulNo,

  /// Follows the name of a food.
  yummy,

  /// A little laugh after the child speaks.
  giggle,

  /// A breath or a calm moment between parts.
  breath,

  /// Gentle help while the child is trying to say the word.
  nudge,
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

  // cheer
  yay(PhraseKind.cheer, 'يَاااي', 'yay'),
  wow(PhraseKind.cheer, 'وَاااو', 'wow'),
  bravo(PhraseKind.cheer, 'بِرَافُو', 'bravo'),
  yaSalam(PhraseKind.cheer, 'يَا سَلَام', 'ya_salam'),
  yahoo(PhraseKind.cheer, 'يَاهُوو', 'yahoo'),
  excellentIndeed(PhraseKind.cheer, 'مُمْتَازٌ جِدًّا', 'excellent_indeed'),
  beautiful(PhraseKind.cheer, 'جَمِيلٌ', 'beautiful'),
  beautifulIndeed(PhraseKind.cheer, 'جَمِيلٌ جِدًّا', 'beautiful_indeed'),
  wonderfulIndeed(PhraseKind.cheer, 'رَائِعٌ جِدًّا', 'wonderful_indeed'),
  mashallah(PhraseKind.cheer, 'مَا شَاءَ اللَّه', 'mashallah'),
  tabarak(PhraseKind.cheer, 'تَبَارَكَ اللَّه', 'tabarak'),
  howLovely(PhraseKind.cheer, 'يَا حَلَاوَة', 'how_lovely'),
  allahAllah(PhraseKind.cheer, 'اللَّه اللَّه', 'allah_allah'),
  right(PhraseKind.cheer, 'صَحٌّ', 'right'),
  perfect(PhraseKind.cheer, 'تَمَامٌ', 'perfect'),
  hayel(PhraseKind.cheer, 'هَايِل', 'hayel'),
  kafu(PhraseKind.cheer, 'كَفُو', 'kafu'),
  yesYes(PhraseKind.cheer, 'نَعَمْ نَعَمْ نَعَمْ', 'yes_yes'),
  aywa(PhraseKind.cheer, 'أَيْوَه', 'aywa'),
  thatsIt(PhraseKind.cheer, 'هَذَا هُوَ', 'thats_it'),

  // wonder
  oh(PhraseKind.wonder, 'أُوه', 'oh'),
  aha(PhraseKind.wonder, 'آهَا', 'aha'),
  whatCould(PhraseKind.wonder, 'مَا هَذَا يَا تُرَى', 'what_could'),
  letsLook(PhraseKind.wonder, 'لِنَنْظُرْ', 'lets_look'),
  surprise(PhraseKind.wonder, 'مُفَاجَأَة', 'surprise'),
  somethingLovely(PhraseKind.wonder, 'شَيْءٌ جَمِيلٌ', 'something_lovely'),
  wowLovely(PhraseKind.wonder, 'وَاو مَا أَجْمَلَهُ', 'wow_lovely'),
  whosHere(PhraseKind.wonder, 'مَنْ هُنَا', 'whos_here'),
  helloHello(PhraseKind.wonder, 'أَهْلًا أَهْلًا', 'hello_hello'),

  // thinking
  hmm(PhraseKind.thinking, 'هُمْمْم', 'hmm'),
  umm(PhraseKind.thinking, 'أَمْمْم', 'umm'),
  oneMoment(PhraseKind.thinking, 'لَحْظَة لَحْظَة', 'one_moment'),
  letUsSee(PhraseKind.thinking, 'خَلُّونَا نَشُوف', 'let_us_see'),
  wonderWhat(PhraseKind.thinking, 'يَا تُرَى مَا هُوَ', 'wonder_what'),
  thinkALittle(PhraseKind.thinking, 'نُفَكِّرُ قَلِيلًا', 'think_a_little'),
  whereIsIt(PhraseKind.thinking, 'أَيْنَ يَا تُرَى', 'where_is_it'),
  gettingClose(PhraseKind.thinking, 'قَرِيبٌ قَرِيبٌ', 'getting_close'),

  // transition
  comeOn(PhraseKind.transition, 'هَيَّا', 'come_on'),
  yalla(PhraseKind.transition, 'يَلَّا', 'yalla'),
  yallaYalla(PhraseKind.transition, 'يَلَّا يَلَّا', 'yalla_yalla'),
  andNow(PhraseKind.transition, 'وَالْآنَ', 'and_now'),
  okay(PhraseKind.transition, 'طَيِّب', 'okay'),
  alright(PhraseKind.transition, 'حَسَنًا', 'alright'),
  oneTwoThree(
    PhraseKind.transition,
    'وَاحِد اثْنَان ثَلَاثَة',
    'one_two_three',
  ),
  areWeReady(PhraseKind.transition, 'هَلْ نَحْنُ جَاهِزُونَ', 'are_we_ready'),
  newGame(PhraseKind.transition, 'لُعْبَةٌ جَدِيدَةٌ', 'new_game'),
  newAdventure(PhraseKind.transition, 'مُغَامَرَةٌ جَدِيدَةٌ', 'new_adventure'),
  letsPlay(PhraseKind.transition, 'هَيَّا نَلْعَبُ', 'lets_play'),

  // playfulNo
  noNoNo(PhraseKind.playfulNo, 'لَا لَا لَا', 'no_no_no'),
  nuNu(PhraseKind.playfulNo, 'نُو نُو نُو', 'nu_nu'),
  oops(PhraseKind.playfulNo, 'أُوبْس', 'oops'),
  ohNo(PhraseKind.playfulNo, 'أُوه لَا', 'oh_no'),
  easyNow(PhraseKind.playfulNo, 'مَهْلًا مَهْلًا', 'easy_now'),

  // yummy
  yum(PhraseKind.yummy, 'مَمْمْم لَذِيذ', 'yum'),
  yumYum(PhraseKind.yummy, 'يَمْ يَمْ', 'yum_yum'),
  veryTasty(PhraseKind.yummy, 'لَذِيذٌ جِدًّا', 'very_tasty'),
  soTasty(PhraseKind.yummy, 'أَمْمْم مَا أَطْيَبَهُ', 'so_tasty'),

  // giggle
  hehe(PhraseKind.giggle, 'هِهِهِه', 'hehe'),
  haha(PhraseKind.giggle, 'هَاهَاهَا', 'haha'),
  heeHee(PhraseKind.giggle, 'هِي هِي هِي', 'hee_hee'),
  whatFun(PhraseKind.giggle, 'يَا لَلْمَرَح', 'what_fun'),

  // breath
  haah(PhraseKind.breath, 'هَااه', 'haah'),
  phew(PhraseKind.breath, 'فِيُو', 'phew'),
  atLast(PhraseKind.breath, 'أَخِيرًا', 'at_last'),
  ahLovely(PhraseKind.breath, 'آهْ مَا أَجْمَلَ هَذَا', 'ah_lovely'),
  deepBreath(PhraseKind.breath, 'نَأْخُذُ نَفَسًا عَمِيقًا', 'deep_breath'),
  inOut(PhraseKind.breath, 'شَهِيق زَفِير', 'in_out'),

  // nudge
  soClose(PhraseKind.nudge, 'قَرِيبٌ جِدًّا', 'so_close'),
  almost(PhraseKind.nudge, 'تَقْرِيبًا', 'almost'),
  aBitLouder(PhraseKind.nudge, 'بِصَوْتٍ أَعْلَى قَلِيلًا', 'a_bit_louder'),
  iHear(PhraseKind.nudge, 'أَنَا أَسْمَعُ', 'i_hear'),
  togetherTogether(PhraseKind.nudge, 'مَعًا مَعًا', 'together_together'),
  weCan(PhraseKind.nudge, 'نَحْنُ نَسْتَطِيعُ', 'we_can'),
  slowly(PhraseKind.nudge, 'بِهُدُوءٍ وَبِبُطْءٍ', 'slowly'),
  stepByStep(PhraseKind.nudge, 'خُطْوَةً خُطْوَةً', 'step_by_step'),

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
