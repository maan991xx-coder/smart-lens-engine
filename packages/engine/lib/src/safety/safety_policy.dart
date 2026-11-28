/// Fixed safety limits. See SAFETY.md at the repository root.
///
/// These are compile-time constants on purpose: nothing at runtime, not a
/// content pack and not a setting, can loosen them.
abstract final class SafetyPolicy {
  /// Youngest age the product is designed for.
  static const int minimumChildAge = 3;

  /// Ages an entry may require. 3: sound and picture. 6: roots and related words.
  static const Set<int> allowedMinAges = {3, 6};

  /// Vision labels the device must never name to a child, whatever a content
  /// pack says (rule 2). People are excluded so the device never comments on
  /// a person; the rest are sharp or adult objects.
  static const Set<String> blockedVisionLabels = {
    'person',
    'knife',
    'scissors',
    'wine glass',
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
}
