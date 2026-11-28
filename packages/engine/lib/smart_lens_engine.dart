/// Offline, child-safe engine for Smart Lens (المعلم الذكي).
library;

export 'src/content/arabic_text.dart' show ArabicText, ArabicTextProblem;
export 'src/content/content_validator.dart'
    show ContentIssue, ContentValidator, ValidationResult;
export 'src/content/lexicon.dart' show ContentPackException, Lexicon;
export 'src/content/lexicon_entry.dart'
    show Category, LexiconEntry, Review, ReviewStatus;
export 'src/safety/safety_policy.dart' show SafetyPolicy;
