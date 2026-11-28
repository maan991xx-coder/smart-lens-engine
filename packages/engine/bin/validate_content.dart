import 'dart:convert';
import 'dart:io';

import 'package:smart_lens_engine/smart_lens_engine.dart';

/// Checks a content pack and prints every issue.
///
/// Usage: `dart run smart_lens_engine:validate_content <pack.json>`
/// Exits 0 when the pack is valid, 1 when it has issues, 64 on bad usage.
void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('usage: validate_content <pack.json>');
    exit(64);
  }

  final file = File(args.single);
  if (!file.existsSync()) {
    stderr.writeln('not found: ${file.path}');
    exit(64);
  }

  final Object? json;
  try {
    json = jsonDecode(file.readAsStringSync());
  } on FormatException catch (e) {
    stderr.writeln('not valid JSON: ${e.message}');
    exit(1);
  }

  final result = ContentValidator.validate(json);
  for (final issue in result.issues) {
    stdout.writeln('✗ $issue');
  }

  final approved = result.entries.where((e) => e.review.isApproved).length;
  stdout.writeln(
    'pack ${result.packId ?? '?'}: '
    '${result.entries.length} valid entries, $approved approved, '
    '${result.entries.length - approved} awaiting review, '
    '${result.issues.length} issues',
  );

  exit(result.isValid ? 0 : 1);
}
