/// Fixed safety limits. See SAFETY.md at the repository root.
///
/// These are compile-time constants on purpose: nothing at runtime, not a
/// content pack and not a setting, can loosen them.
abstract final class SafetyPolicy {
  /// Youngest age the product is designed for.
  static const int minimumChildAge = 3;

  /// Ages an entry may require. 3: sound and picture. 6: roots and related words.
  static const Set<int> allowedMinAges = {3, 6};

  /// The confidence threshold can be raised by a config, never set below this.
  static const double minConfidenceThreshold = 0.6;

  /// The gap required between the best and second-best guess can be raised,
  /// never set below this. A small gap means the model is torn: stay silent.
  static const double minAmbiguityMargin = 0.1;

  /// A blocked label seen at or above this confidence anywhere in the
  /// results stops the turn, even if something safe is also in view.
  static const double blockedLabelAlertConfidence = 0.2;

  /// Longest session a config may allow before a break.
  static const Duration maxSessionLength = Duration(minutes: 30);

  /// Vision labels the device must never name to a child, whatever a content
  /// pack says (rule 2): weapons, drugs and smoking. Seen anywhere in the
  /// picture, they stop the turn and the device gently moves on.
  ///
  /// People are not blocked: the device names a person simply as «إِنْسَان»,
  /// because the model cannot tell a man from a woman or a child.
  static const Set<String> blockedVisionLabels = {
    'gun',
    'pistol',
    'rifle',
    'cigarette',
    'syringe',
    'pill',
    'medicine',
    'lighter',
    'razor',
  };

  /// Sharp things the device names, then always follows with the fixed
  /// caution phrase «اِنْتِبَاهٌ هَذَا شَيْءٌ حَادٌّ نَتْرُكُهُ لِلْكِبَارِ».
  static const Set<String> cautionVisionLabels = {'knife', 'scissors'};
}
