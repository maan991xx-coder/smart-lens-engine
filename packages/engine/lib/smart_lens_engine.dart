/// Offline, child-safe engine for Smart Lens (المعلم الذكي).
library;

export 'src/content/arabic_text.dart' show ArabicText, ArabicTextProblem;
export 'src/content/content_validator.dart'
    show ContentIssue, ContentValidator, ValidationResult;
export 'src/content/lexicon.dart' show ContentPackException, Lexicon;
export 'src/content/lexicon_entry.dart'
    show Category, Gender, LexiconEntry, Review, ReviewStatus, Sentence;
export 'src/safety/safety_policy.dart' show SafetyPolicy;
export 'src/ports/ports.dart'
    show
        Camera,
        Clock,
        Frame,
        HeardResult,
        Listener,
        Recognition,
        Recognizer,
        Speaker,
        SystemClock;
export 'src/session/progress.dart'
    show InMemoryProgressStore, ProgressStore, WordProgress;
export 'src/session/safe_phrase.dart' show PhraseKind, PhrasePicker, SafePhrase;
export 'src/session/safety_gate.dart'
    show GateDecision, RetryReason, SafetyGate, SayRetry, SayWord;
export 'src/session/tutor_config.dart' show TutorConfig;
export 'src/session/tutor_session.dart'
    show
        Busy,
        Retried,
        SessionEnded,
        SessionState,
        ShowPhrase,
        ShowQuest,
        ShowSentence,
        ShowWord,
        StateChanged,
        TurnFailed,
        TurnOutcome,
        TutorEvent,
        TutorSession,
        WordTaught;
export 'src/content/word_source.dart' show WordSource;
export 'src/session/word_quest.dart' show WordQuest;
export 'src/vision/detection.dart' show BoundingBox, Detection, DetectionFocus;
