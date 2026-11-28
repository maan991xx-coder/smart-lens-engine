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

  double get area =>
      (right - left).clamp(0.0, 1.0) * (bottom - top).clamp(0.0, 1.0);

  /// Intersection over union with [other], 0 to 1.
  double overlap(BoundingBox other) {
    final w =
        (right < other.right ? right : other.right) -
        (left > other.left ? left : other.left);
    final h =
        (bottom < other.bottom ? bottom : other.bottom) -
        (top > other.top ? top : other.top);
    if (w <= 0 || h <= 0) return 0;
    final inter = w * h;
    return inter / (area + other.area - inter);
  }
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
/// The whole picture counts. The device picks the main object: the most
/// confident one, helped a little by being large and near the middle, so a
/// child does not need to aim precisely. Other labels on the same object
/// (the detector's competing guesses) are kept so the gate can still notice
/// when the model is torn. Blocked objects count wherever they are, so the
/// gate can stay silent about any scene that contains one.
abstract final class DetectionFocus {
  /// Boxes overlapping the main one at least this much are the same object.
  static const double sameObjectOverlap = 0.3;

  /// The object the child is most likely showing, or null.
  static Detection? main(List<Detection> detections) {
    Detection? best;
    var bestRank = double.negativeInfinity;
    for (final d in detections) {
      if (SafetyPolicy.blockedVisionLabels.contains(d.label)) continue;
      final rank = _rank(d);
      if (rank > bestRank) {
        best = d;
        bestRank = rank;
      }
    }
    return best;
  }

  static List<Recognition> focus(List<Detection> detections) {
    final mainObject = main(detections);
    final best = <String, double>{};
    for (final d in detections) {
      final relevant =
          SafetyPolicy.blockedVisionLabels.contains(d.label) ||
          (mainObject != null &&
              d.box.overlap(mainObject.box) >= sameObjectOverlap);
      if (!relevant) continue;
      final previous = best[d.label];
      if (previous == null || d.score > previous) best[d.label] = d.score;
    }
    return [
      for (final MapEntry(:key, :value) in best.entries)
        Recognition(key, value),
    ];
  }

  /// Confidence first; size and closeness to the middle break near-ties.
  static double _rank(Detection d) {
    final b = d.box;
    final cx = (b.left + b.right) / 2, cy = (b.top + b.bottom) / 2;
    final offCentre = ((cx - 0.5).abs() + (cy - 0.5).abs()).clamp(0.0, 1.0);
    final size = (b.area / 0.25).clamp(0.0, 1.0);
    return d.score + 0.1 * (1 - offCentre) + 0.1 * size;
  }
}
