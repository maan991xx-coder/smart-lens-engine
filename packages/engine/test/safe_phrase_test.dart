import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

void main() {
  for (final phrase in SafePhrase.values) {
    test('${phrase.name} is fully diacritized Arabic', () {
      expect(ArabicText.checkFullyDiacritized(phrase.arabic), isEmpty);
    });

    test('${phrase.name} has a pack audio path', () {
      expect(phrase.audio, matches(RegExp(r'^audio/ar/phrase_[a-z_]+\.opus$')));
    });
  }
}
