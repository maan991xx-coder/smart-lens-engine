import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

import 'fakes.dart';
import 'test_lexicon.dart';

void main() {
  late FakeCamera camera;
  late FakeRecognizer recognizer;
  late FakeSpeaker speaker;
  late FakeListener listener;
  late FakeClock clock;
  late InMemoryProgressStore progress;
  late TutorSession session;
  late List<TutorEvent> events;

  final lexicon = testLexicon();

  /// Every audio path the device may ever play.
  final allowedAudio = {
    for (final e in lexicon.approved) e.audio!,
    for (final e in sharpLexicon().approved) e.audio!,
    for (final e in sentenceLexicon().approved) ...[
      e.audio!,
      for (final s in e.sentences) s.audio!,
    ],
    for (final p in SafePhrase.values) p.audio,
  };

  /// What was played, with each phrase shown as its kind (the exact variant
  /// rotates) and each word as its audio path.
  List<String> heard() => [
    for (final path in speaker.played)
      SafePhrase.values
              .where((p) => p.audio == path)
              .map((p) => p.kind.name)
              .firstOrNull ??
          path,
  ];

  TutorSession build({int childAge = 4, Lexicon? words, bool quests = false}) {
    final s = TutorSession(
      lexicon: words ?? lexicon,
      config: TutorConfig(childAge: childAge),
      camera: camera,
      recognizer: recognizer,
      speaker: speaker,
      listener: listener,
      progress: progress,
      clock: clock,
      quests: quests,
    );
    s.events.listen(events.add);
    return s;
  }

  setUp(() {
    camera = FakeCamera();
    recognizer = FakeRecognizer();
    speaker = FakeSpeaker()..camera = camera;
    listener = FakeListener();
    clock = FakeClock(DateTime.utc(2026, 11, 28, 18));
    progress = InMemoryProgressStore();
    events = [];
    session = build();
  });

  tearDown(() {
    // Rule 1: nothing outside the lexicon and the fixed phrases is ever played.
    expect(speaker.played.toSet().difference(allowedAudio), isEmpty);
    // Rule 3: every frame is wiped by the end of every turn.
    expect(camera.captured.every((f) => f.isWiped), isTrue);
    // Rule 3: no frame is still readable while the device speaks.
    expect(speaker.framesWipedWhenSpeaking, everyElement(isTrue));
    // Rule 1: the screen only shows lexicon words and fixed phrases.
    for (final e in events) {
      expect(
        e,
        anyOf(
          isA<StateChanged>(),
          isA<ShowWord>(),
          isA<ShowPhrase>(),
          isA<ShowSentence>(),
          isA<ShowQuest>(),
        ),
      );
    }
  });

  group('a confident, approved object', () {
    setUp(() => recognizer.next = [const Recognition('cup', 0.95)]);

    test('says the word, listens, praises, and records a star', () async {
      final outcome = await session.runTurn();

      expect(outcome, isA<WordTaught>());
      expect((outcome as WordTaught).repeated, isTrue);
      // «هَذَا كُوب. مَنْ يَقُولُهَا مَعِي؟ كُوب» … «رَائِعٌ»
      expect(heard(), [
        'thisMasculine',
        'audio/ar/cup.opus',
        'repeatInvite',
        'audio/ar/cup.opus',
        'praise',
      ]);
      expect(recognizer.frameWasReadable, isTrue);
      expect(listener.lastTimeout, session.config.listenTimeout);

      final saved = progress.all['cup']!;
      expect(saved.attempts, 1);
      expect(saved.stars, 1);
      expect(session.state, SessionState.idle);
    });

    test(
      'a silent child hears "let\'s say it together" and the word again',
      () async {
        listener.next = const HeardResult.silence();

        final outcome = await session.runTurn() as WordTaught;

        expect(outcome.repeated, isFalse);
        expect(heard(), [
          'thisMasculine',
          'audio/ar/cup.opus',
          'repeatInvite',
          'audio/ar/cup.opus',
          'sayItTogether',
          'audio/ar/cup.opus',
        ]);
        expect(progress.all['cup']!.attempts, 1);
        expect(progress.all['cup']!.stars, 0);
      },
    );

    test('stars stop at three', () async {
      for (var i = 0; i < 5; i++) {
        await session.runTurn();
      }
      expect(progress.all['cup']!.attempts, 5);
      expect(progress.all['cup']!.stars, WordProgress.maxStars);
    });

    test('a feminine word starts with «هَذِهِ»', () async {
      recognizer.next = [const Recognition('sports ball', 0.95)];
      await session.runTurn();
      expect(heard().take(2), ['thisFeminine', 'audio/ar/ball.opus']);
    });

    test('praise and invitations change from turn to turn', () async {
      final praises = <String>{};
      for (var i = 0; i < 6; i++) {
        speaker.played.clear();
        await session.runTurn();
        praises.add(speaker.played.last);
      }
      expect(praises.length, greaterThan(1));
    });

    test('the screen shows the sentence, then the praise', () async {
      await session.runTurn();
      final shown = events
          .where((e) => e is ShowWord || e is ShowPhrase)
          .map(
            (e) => switch (e) {
              ShowWord(:final entry) => entry.arabic,
              ShowPhrase(:final phrase) => phrase.arabic,
              _ => '',
            },
          )
          .toList();
      expect(shown, hasLength(5));
      expect(shown.take(2), [SafePhrase.thisMasculine.arabic, 'كُوب']);
      expect(shown[3], 'كُوب');
      expect(
        SafePhrase.of(PhraseKind.praise).map((p) => p.arabic),
        contains(shown.last),
      );
    });

    test('the states run in order and end idle', () async {
      await session.runTurn();
      final states = events
          .whereType<StateChanged>()
          .map((e) => e.state)
          .toList();
      expect(states, [
        SessionState.capturing,
        SessionState.recognizing,
        SessionState.speaking,
        SessionState.listening,
        SessionState.speaking,
        SessionState.idle,
      ]);
    });
  });

  group('the look-for game', () {
    setUp(() => session = build(quests: true));

    test('after a word, invites the child to look for another', () async {
      recognizer.next = [const Recognition('cup', 0.95)];
      await session.runTurn();
      // The only other findable word for a 4-year-old is the ball.
      expect(heard().skip(5), ['questInvite', 'audio/ar/ball.opus']);
      expect(session.quest?.id, 'ball');
      expect(events.whereType<ShowQuest>().single.entry.id, 'ball');
    });

    test('finding it is celebrated, then a new quest starts', () async {
      recognizer.next = [const Recognition('cup', 0.95)];
      await session.runTurn();
      speaker.played.clear();
      recognizer.next = [const Recognition('sports ball', 0.95)];
      final outcome = await session.runTurn() as WordTaught;
      expect(outcome.foundQuest, isTrue);
      expect(heard().take(2), ['foundIt', 'audio/ar/ball.opus']);
      expect(session.quest?.id, 'cup');
    });

    test('a different object does not end the quest', () async {
      recognizer.next = [const Recognition('cup', 0.95)];
      await session.runTurn();
      final outcome = await session.runTurn() as WordTaught;
      expect(outcome.foundQuest, isFalse);
      expect(session.quest?.id, 'ball');
    });
  });

  test('example sentences follow the word', () async {
    session = build(words: sentenceLexicon());
    recognizer.next = [const Recognition('car', 0.95)];
    await session.runTurn();
    expect(heard().take(4), [
      'thisFeminine',
      'audio/ar/car.opus',
      'audio/ar/car_s1.opus',
      'audio/ar/car_s2.opus',
    ]);
    expect(
      events.whereType<ShowSentence>().map((e) => e.sentence.arabic),
      hasLength(2),
    );
  });

  test('a sharp object is named, then always the caution phrase', () async {
    session = build(words: sharpLexicon());
    recognizer.next = [const Recognition('scissors', 0.95)];
    await session.runTurn();
    expect(heard().take(3), [
      'thisMasculine',
      'audio/ar/scissors.opus',
      'caution',
    ]);
  });

  test('a person is named simply, as «إِنْسَان»', () async {
    session = build(words: sharpLexicon());
    recognizer.next = [const Recognition('person', 0.95)];
    expect(await session.runTurn(), isA<WordTaught>());
    expect(heard().take(2), ['thisMasculine', 'audio/ar/person.opus']);
  });

  group('nothing safe to name', () {
    for (final (name, recs, reason, kind) in [
      (
        'nothing seen',
        <Recognition>[],
        RetryReason.nothingSeen,
        PhraseKind.lookCloser,
      ),
      (
        'low confidence',
        [const Recognition('cup', 0.5)],
        RetryReason.lowConfidence,
        PhraseKind.lookCloser,
      ),
      (
        'something blocked in view',
        [const Recognition('gun', 0.9)],
        RetryReason.blockedInView,
        PhraseKind.findSomething,
      ),
      (
        'a draft word',
        [const Recognition('cat', 0.99)],
        RetryReason.notInLexicon,
        PhraseKind.notLearnedYet,
      ),
      (
        'a word for older children',
        [const Recognition('book', 0.99)],
        RetryReason.notInLexicon,
        PhraseKind.notLearnedYet,
      ),
    ]) {
      test('$name: plays one ${kind.name} phrase', () async {
        recognizer.next = recs;
        final outcome = await session.runTurn();
        expect((outcome as Retried).reason, reason);
        expect(heard(), [kind.name]);
        expect(listener.lastTimeout, isNull);
        expect(progress.all, isEmpty);
      });
    }
  });

  group('hardware failures never reach the child as errors', () {
    test('camera failure', () async {
      camera.failWith = StateError('camera unplugged');
      final outcome = await session.runTurn();
      expect(outcome, isA<TurnFailed>());
      expect(heard(), ['lookCloser']);
      expect(session.state, SessionState.idle);
    });

    test('recognizer failure still wipes the frame', () async {
      recognizer.failWith = StateError('model crashed');
      final outcome = await session.runTurn();
      expect(outcome, isA<TurnFailed>());
      expect(camera.captured.single.isWiped, isTrue);
    });

    test('speaker failure', () async {
      recognizer.next = [const Recognition('cup', 0.95)];
      speaker.failWith = StateError('no audio');
      final outcome = await session.runTurn();
      expect(outcome, isA<TurnFailed>());
      expect(session.state, SessionState.idle);
    });

    test('the session keeps working after a failure', () async {
      recognizer.failWith = StateError('model crashed');
      await session.runTurn();
      recognizer.failWith = null;
      recognizer.next = [const Recognition('cup', 0.95)];
      expect(await session.runTurn(), isA<WordTaught>());
    });
  });

  test('a second press during a turn is ignored', () async {
    recognizer.next = [const Recognition('cup', 0.95)];
    final first = session.runTurn();
    final second = await session.runTurn();
    expect(second, isA<Busy>());
    expect(await first, isA<WordTaught>());
    expect(camera.captured, hasLength(1));
  });

  group('session limits', () {
    test(
      'after the session length, says "time for a break" and ends',
      () async {
        clock.advance(session.config.sessionLength);
        final outcome = await session.runTurn();
        expect(outcome, isA<SessionEnded>());
        expect(heard(), ['timeForBreak']);
        expect(session.isEnded, isTrue);
        expect(camera.captured, isEmpty);
      },
    );

    test('an ended session refuses more turns', () async {
      await session.end();
      expect(await session.runTurn(), isA<SessionEnded>());
      expect(camera.captured, isEmpty);
      expect(speaker.played, isEmpty);
    });

    test('just under the limit still runs a turn', () async {
      recognizer.next = [const Recognition('cup', 0.95)];
      clock.advance(session.config.sessionLength - const Duration(seconds: 1));
      expect(await session.runTurn(), isA<WordTaught>());
    });
  });

  test('progress stores only the word id, attempts and stars', () async {
    recognizer.next = [const Recognition('cup', 0.95)];
    await session.runTurn();
    final saved = progress.all.values.single;
    expect(progress.all.keys, ['cup']);
    expect(saved.entryId, 'cup');
  });
}
