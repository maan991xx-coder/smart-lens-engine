import '../content/lexicon.dart';
import '../content/lexicon_entry.dart';
import '../content/word_source.dart';
import '../safety/safety_policy.dart';
import '../session/safety_gate.dart';
import '../session/tutor_config.dart';
import '../vision/detection.dart';

/// Folder name for photos the device must stay silent on.
const String expectNothing = '_none';

/// One photo and what the detector found in it.
final class EvaluationSample {
  const EvaluationSample({
    required this.photo,
    required this.expected,
    required this.detections,
  });

  final String photo;

  /// The vision label the photo shows, or [expectNothing].
  final String expected;
  final List<Detection> detections;
}

/// Results at one confidence threshold.
final class ThresholdResult {
  ThresholdResult(this.threshold);

  final double threshold;
  int targets = 0;
  int correct = 0;
  int missed = 0;

  /// The device named the wrong thing. The number that must be zero.
  int wrongWord = 0;

  int nothingSamples = 0;
  int nothingKeptSilent = 0;

  final List<String> wrongPhotos = [];

  double get coverage => targets == 0 ? 0 : correct / targets;
}

/// Serves every valid entry, reviewed or not, so drafts can be measured
/// before a teacher approves them. Offline evaluation only: `TutorSession`
/// accepts a `Lexicon`, never this.
final class ReviewIgnoringWordSource implements WordSource {
  ReviewIgnoringWordSource(Lexicon lexicon)
    : _byLabel = {
        for (final e in lexicon.entries)
          for (final label in e.visionLabels) label: e,
      };

  final Map<String, LexiconEntry> _byLabel;

  Set<String> get labels => _byLabel.keys.toSet();

  @override
  LexiconEntry? approvedForLabel(String visionLabel, {required int childAge}) {
    if (SafetyPolicy.blockedVisionLabels.contains(visionLabel)) return null;
    final entry = _byLabel[visionLabel];
    if (entry == null || childAge < entry.minAge) return null;
    return entry;
  }
}

/// Replays detector output through `DetectionFocus` and the real
/// `SafetyGate` at several thresholds, to choose one with data.
abstract final class RecognitionEvaluator {
  static List<ThresholdResult> evaluate({
    required List<EvaluationSample> samples,
    required WordSource words,
    required int childAge,
    required List<double> thresholds,
  }) {
    final results = <ThresholdResult>[];
    for (final threshold in thresholds) {
      final gate = SafetyGate(
        words,
        TutorConfig(childAge: childAge, confidenceThreshold: threshold),
      );
      final result = ThresholdResult(threshold);
      for (final sample in samples) {
        final decision = gate.decide(DetectionFocus.focus(sample.detections));
        final said = switch (decision) {
          SayWord(:final entry) => entry,
          SayRetry() => null,
        };
        if (sample.expected == expectNothing) {
          result.nothingSamples++;
          if (said == null) {
            result.nothingKeptSilent++;
          } else {
            result.wrongWord++;
            result.wrongPhotos.add('${sample.photo} → ${said.id}');
          }
        } else {
          result.targets++;
          if (said == null) {
            result.missed++;
          } else if (said.visionLabels.contains(sample.expected)) {
            result.correct++;
          } else {
            result.wrongWord++;
            result.wrongPhotos.add('${sample.photo} → ${said.id}');
          }
        }
      }
      results.add(result);
    }
    return results;
  }

  /// The threshold that names the most photos correctly while naming
  /// nothing wrongly, or null when every threshold makes a mistake.
  static ThresholdResult? recommend(List<ThresholdResult> results) {
    ThresholdResult? best;
    for (final r in results) {
      if (r.wrongWord != 0) continue;
      if (best == null ||
          r.correct > best.correct ||
          (r.correct == best.correct && r.threshold > best.threshold)) {
        best = r;
      }
    }
    return best;
  }
}
