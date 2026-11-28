import '../ports/ports.dart';
import '../safety/safety_policy.dart';

/// A box in normalized image coordinates, 0.0 to 1.0, top-left origin.
final class BoundingBox {
  const BoundingBox({
    required this.top,
    required this.left,
    required this.bottom,
    required this.right,
  });

  final double top;
  final double left;
  final double bottom;
  final double right;

  bool contains(double x, double y) =>
      left <= x && x <= right && top <= y && y <= bottom;
}

/// One object found by a detector, with where it is.
final class Detection {
  const Detection(this.label, this.score, this.box);

  final String label;
  final double score;
  final BoundingBox box;
}

/// Turns detections into the recognitions the safety gate judges.
///
/// The child points the lens at one thing, so only objects under the centre
/// of the picture count. Blocked objects count wherever they are, so the gate
/// can stay silent about any scene that contains one.
abstract final class DetectionFocus {
  static List<Recognition> focus(List<Detection> detections) {
    final best = <String, double>{};
    for (final d in detections) {
      final relevant =
          SafetyPolicy.blockedVisionLabels.contains(d.label) ||
          d.box.contains(0.5, 0.5);
      if (!relevant) continue;
      final previous = best[d.label];
      if (previous == null || d.score > previous) best[d.label] = d.score;
    }
    return [
      for (final MapEntry(:key, :value) in best.entries)
        Recognition(key, value),
    ];
  }
}
