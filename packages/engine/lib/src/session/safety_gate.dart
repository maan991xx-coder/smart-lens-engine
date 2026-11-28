import '../content/lexicon.dart';
import '../content/lexicon_entry.dart';
import '../ports/ports.dart';
import '../safety/safety_policy.dart';
import 'tutor_config.dart';

/// Why the gate refused to name anything.
enum RetryReason {
  /// The model returned nothing.
  nothingSeen,

  /// A blocked object (a person, a knife…) is in view.
  blockedInView,

  /// The best guess is below the confidence threshold.
  lowConfidence,

  /// The best two guesses are too close to call.
  ambiguous,

  /// The object is unknown, unreviewed, or for an older child.
  notInLexicon,
}

/// The gate's answer: either a reviewed word, or a reason to say the fixed
/// retry phrase.
sealed class GateDecision {
  const GateDecision();
}

final class SayWord extends GateDecision {
  const SayWord(this.entry, this.confidence);

  final LexiconEntry entry;
  final double confidence;
}

final class SayRetry extends GateDecision {
  const SayRetry(this.reason);

  final RetryReason reason;
}

/// The single point every recognition passes through before the child hears
/// anything (safety rules 1 and 2). Pure and synchronous, so every case is
/// easy to test.
final class SafetyGate {
  const SafetyGate(this._lexicon, this._config);

  final Lexicon _lexicon;
  final TutorConfig _config;

  GateDecision decide(List<Recognition> recognitions) {
    if (recognitions.isEmpty) return const SayRetry(RetryReason.nothingSeen);

    // A blocked object anywhere in view stops the turn, even if something
    // safe is also there: the device never comments on that scene.
    final blockedInView = recognitions.any(
      (r) =>
          r.confidence >= SafetyPolicy.blockedLabelAlertConfidence &&
          SafetyPolicy.blockedVisionLabels.contains(r.label),
    );
    if (blockedInView) return const SayRetry(RetryReason.blockedInView);

    final sorted = [...recognitions]
      ..sort((a, b) => b.confidence.compareTo(a.confidence));
    final best = sorted.first;

    if (best.confidence < _config.confidenceThreshold) {
      return const SayRetry(RetryReason.lowConfidence);
    }

    if (sorted.length > 1) {
      final second = sorted[1];
      // Two labels for the same reviewed word (say "cup" and "mug") are not
      // a real disagreement.
      final bestId = _lexicon
          .approvedForLabel(best.label, childAge: _config.childAge)
          ?.id;
      final secondId = _lexicon
          .approvedForLabel(second.label, childAge: _config.childAge)
          ?.id;
      final sameWord = bestId != null && bestId == secondId;
      if (!sameWord &&
          best.confidence - second.confidence < _config.ambiguityMargin) {
        return const SayRetry(RetryReason.ambiguous);
      }
    }

    final entry = _lexicon.approvedForLabel(
      best.label,
      childAge: _config.childAge,
    );
    if (entry == null) return const SayRetry(RetryReason.notInLexicon);
    return SayWord(entry, best.confidence);
  }
}
