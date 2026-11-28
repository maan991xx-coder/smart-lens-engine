import '../safety/safety_policy.dart';

/// Per-child settings. The constructor refuses any value that would loosen
/// the limits in [SafetyPolicy].
final class TutorConfig {
  TutorConfig({
    required this.childAge,
    this.confidenceThreshold = 0.65,
    this.ambiguityMargin = 0.15,
    this.sessionLength = const Duration(minutes: 15),
    this.listenTimeout = const Duration(seconds: 4),
  }) {
    if (childAge < SafetyPolicy.minimumChildAge || childAge > 12) {
      throw ArgumentError.value(childAge, 'childAge', 'must be 3 to 12');
    }
    if (confidenceThreshold < SafetyPolicy.minConfidenceThreshold ||
        confidenceThreshold > 1) {
      throw ArgumentError.value(
        confidenceThreshold,
        'confidenceThreshold',
        'must be between ${SafetyPolicy.minConfidenceThreshold} and 1',
      );
    }
    if (ambiguityMargin < SafetyPolicy.minAmbiguityMargin ||
        ambiguityMargin > 1) {
      throw ArgumentError.value(
        ambiguityMargin,
        'ambiguityMargin',
        'must be between ${SafetyPolicy.minAmbiguityMargin} and 1',
      );
    }
    if (sessionLength <= Duration.zero ||
        sessionLength > SafetyPolicy.maxSessionLength) {
      throw ArgumentError.value(
        sessionLength,
        'sessionLength',
        'must be positive and at most ${SafetyPolicy.maxSessionLength}',
      );
    }
    if (listenTimeout <= Duration.zero ||
        listenTimeout > const Duration(seconds: 10)) {
      throw ArgumentError.value(
        listenTimeout,
        'listenTimeout',
        'must be positive and at most 10 seconds',
      );
    }
  }

  final int childAge;

  /// The best guess must reach this confidence before anything is said.
  final double confidenceThreshold;

  /// The best guess must beat the second by at least this much.
  final double ambiguityMargin;

  final Duration sessionLength;
  final Duration listenTimeout;
}
