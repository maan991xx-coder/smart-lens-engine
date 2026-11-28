import 'dart:async';

import '../content/lexicon.dart';
import '../content/lexicon_entry.dart';
import '../ports/ports.dart';
import 'progress.dart';
import 'safe_phrase.dart';
import 'safety_gate.dart';
import 'tutor_config.dart';

/// Where a session is in its turn loop.
enum SessionState { idle, capturing, recognizing, speaking, listening, ended }

/// What the app should show. The only text a child ever sees comes through
/// [ShowWord] (a reviewed lexicon entry) or [ShowPhrase] (a fixed phrase).
sealed class TutorEvent {
  const TutorEvent();
}

final class StateChanged extends TutorEvent {
  const StateChanged(this.state);
  final SessionState state;
}

final class ShowWord extends TutorEvent {
  const ShowWord(this.entry);
  final LexiconEntry entry;
}

final class ShowPhrase extends TutorEvent {
  const ShowPhrase(this.phrase);
  final SafePhrase phrase;
}

/// How one turn ended.
sealed class TurnOutcome {
  const TurnOutcome();
}

/// A word was taught. [repeated] is true when the child said it back.
final class WordTaught extends TurnOutcome {
  const WordTaught(this.entry, {required this.repeated});
  final LexiconEntry entry;
  final bool repeated;
}

/// Nothing safe to name; a guiding phrase was played instead.
final class Retried extends TurnOutcome {
  const Retried(this.reason);
  final RetryReason reason;
}

/// A turn was already running; this request was ignored.
final class Busy extends TurnOutcome {
  const Busy();
}

/// The session is over (time limit or ended by the app).
final class SessionEnded extends TurnOutcome {
  const SessionEnded();
}

/// A hardware adapter failed. The child heard a "let's come closer" phrase
/// if the speaker still worked; the app may log [error] locally.
final class TurnFailed extends TurnOutcome {
  const TurnFailed(this.error);
  final Object error;
}

/// One child's learning session: the full loop from pressing the button to
/// praise, with every safety rule applied on every path.
///
/// One turn: capture → recognize → wipe the frame → safety gate →
/// «هَذِهِ ثَلَّاجَة» → an invitation to repeat and the word again → listen →
/// praise, or "let's say it together" and the word → record progress.
///
/// When there is nothing safe to name, the child hears a guiding phrase that
/// fits the reason ("let's come closer", "something new, we'll learn its
/// name soon"), never a "no". Phrases rotate so the child is not bored.
final class TutorSession {
  TutorSession({
    required Lexicon lexicon,
    required this.config,
    required Camera camera,
    required Recognizer recognizer,
    required Speaker speaker,
    required Listener listener,
    required ProgressStore progress,
    Clock clock = const SystemClock(),
    PhrasePicker? phrases,
  }) : _gate = SafetyGate(lexicon, config),
       _phrases = phrases ?? PhrasePicker(),
       _camera = camera,
       _recognizer = recognizer,
       _speaker = speaker,
       _listener = listener,
       _progress = progress,
       _clock = clock,
       _startedAt = clock.now();

  final TutorConfig config;
  final SafetyGate _gate;
  final PhrasePicker _phrases;
  final Camera _camera;
  final Recognizer _recognizer;
  final Speaker _speaker;
  final Listener _listener;
  final ProgressStore _progress;
  final Clock _clock;
  final DateTime _startedAt;

  final StreamController<TutorEvent> _events =
      StreamController<TutorEvent>.broadcast(sync: true);

  SessionState _state = SessionState.idle;
  bool _busy = false;

  /// Everything the app needs to draw the screen.
  Stream<TutorEvent> get events => _events.stream;

  SessionState get state => _state;

  bool get isEnded => _state == SessionState.ended;

  /// Runs one turn. Never throws: every failure becomes a [TurnOutcome].
  Future<TurnOutcome> runTurn() async {
    if (isEnded) return const SessionEnded();
    if (_busy) return const Busy();

    if (_clock.now().difference(_startedAt) >= config.sessionLength) {
      await _endWithBreak();
      return const SessionEnded();
    }

    _busy = true;
    Frame? frame;
    try {
      _setState(SessionState.capturing);
      frame = await _camera.capture();

      _setState(SessionState.recognizing);
      final recognitions = await _recognizer.recognize(frame);

      // Safety rule 3: the image is gone before anything is said.
      frame.wipe();

      switch (_gate.decide(recognitions)) {
        case SayRetry(:final reason):
          await _say(guidanceFor(reason));
          return Retried(reason);
        case SayWord(:final entry, :final caution):
          return await _teach(entry, caution: caution);
      }
    } catch (error) {
      // Safety rule 3 holds on the failure path too: wipe before speaking.
      frame?.wipe();
      try {
        await _say(PhraseKind.lookCloser);
      } catch (_) {
        // The speaker failed too; the app shows the error state.
      }
      return TurnFailed(error);
    } finally {
      frame?.wipe();
      _busy = false;
      if (!isEnded) _setState(SessionState.idle);
    }
  }

  /// Ends the session now, for example when a parent closes the app.
  Future<void> end() async {
    if (isEnded) return;
    _setState(SessionState.ended);
    await _events.close();
  }

  Future<TurnOutcome> _teach(
    LexiconEntry entry, {
    required bool caution,
  }) async {
    // «هَذِهِ ثَلَّاجَة»
    await _say(switch (entry.gender) {
      Gender.masculine => PhraseKind.thisMasculine,
      Gender.feminine => PhraseKind.thisFeminine,
    });
    await _sayWord(entry);
    if (caution) await _say(PhraseKind.caution);

    // «مَنْ يَقُولُهَا مَعِي؟ ثَلَّاجَة»
    await _say(PhraseKind.repeatInvite);
    await _sayWord(entry);

    _setState(SessionState.listening);
    final heard = await _listener.listen(timeout: config.listenTimeout);

    if (heard.speechDetected) {
      await _say(PhraseKind.praise);
    } else {
      // Safety rule 6: never "wrong". Say it again, together.
      await _say(PhraseKind.sayItTogether);
      await _sayWord(entry);
    }

    final previous = await _progress.load(entry.id);
    final current =
        (previous ?? WordProgress(entryId: entry.id, attempts: 0, stars: 0))
            .record(repeated: heard.speechDetected);
    await _progress.save(current);

    return WordTaught(entry, repeated: heard.speechDetected);
  }

  Future<void> _sayWord(LexiconEntry entry) async {
    _setState(SessionState.speaking);
    _emit(ShowWord(entry));
    // Approved entries always carry audio; the validator guarantees it.
    await _speaker.play(entry.audio!);
  }

  /// The guiding phrase for a turn with nothing safe to name.
  static PhraseKind guidanceFor(RetryReason reason) => switch (reason) {
    RetryReason.nothingSeen ||
    RetryReason.lowConfidence ||
    RetryReason.ambiguous => PhraseKind.lookCloser,
    RetryReason.notInLexicon => PhraseKind.notLearnedYet,
    RetryReason.blockedInView => PhraseKind.findSomething,
  };

  Future<void> _say(PhraseKind kind) => _sayPhrase(_phrases.next(kind));

  Future<void> _sayPhrase(SafePhrase phrase) async {
    _setState(SessionState.speaking);
    _emit(ShowPhrase(phrase));
    await _speaker.play(phrase.audio);
  }

  Future<void> _endWithBreak() async {
    try {
      await _say(PhraseKind.timeForBreak);
    } catch (_) {
      // Ending the session matters more than the goodbye.
    }
    await end();
  }

  void _setState(SessionState next) {
    if (_state == next || isEnded) return;
    _state = next;
    _emit(StateChanged(next));
  }

  void _emit(TutorEvent event) {
    if (!_events.isClosed) _events.add(event);
  }
}
