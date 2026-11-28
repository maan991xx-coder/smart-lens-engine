import 'dart:io';

import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

/// The real seed pack shipped in content/lexicon.json.
void main() {
  final file = File('../../content/lexicon.json');

  test('the seed pack loads with no issues', () {
    final lexicon = Lexicon.fromJsonString(file.readAsStringSync());
    expect(lexicon.entries, hasLength(greaterThanOrEqualTo(30)));
  });

  test('every seed entry is still a draft until a teacher reviews it', () {
    final lexicon = Lexicon.fromJsonString(file.readAsStringSync());
    expect(
      lexicon.approved,
      isEmpty,
      reason: 'Claude drafted these words; only a human reviewer approves.',
    );
    expect(lexicon.approvedForLabel('cup', childAge: 5), isNull);
  });
}
