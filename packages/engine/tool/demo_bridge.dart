/// Owner's try-it page: exposes the real safety gate to the browser.
///
/// Compiled to JavaScript for `demo/` by `demo/build.sh`. It serves draft
/// words through `ReviewIgnoringWordSource`, so it is for the project team
/// to try the model, never for a child.
library;

import 'dart:convert';
import 'dart:js_interop';

import 'package:smart_lens_engine/evaluation.dart';
import 'package:smart_lens_engine/smart_lens_engine.dart';

@JS('smartLensDecide')
external set _smartLensDecide(JSFunction value);

String? _loadedSource;
ReviewIgnoringWordSource? _words;

void main() {
  _smartLensDecide = _decide.toJS;
}

/// [detectionsJson] is a list of `{label, score, box: {top, left, bottom,
/// right}}` in normalized coordinates. Returns the gate's decision as JSON.
String _decide(
  String lexiconJson,
  String detectionsJson,
  int childAge,
  double threshold,
) {
  try {
    if (!identical(lexiconJson, _loadedSource)) {
      _words = ReviewIgnoringWordSource(Lexicon.fromJsonString(lexiconJson));
      _loadedSource = lexiconJson;
    }
    final detections = [
      for (final d in jsonDecode(detectionsJson) as List<dynamic>)
        _detection(d as Map<String, dynamic>),
    ];
    final focused = DetectionFocus.focus(detections);
    final gate = SafetyGate(
      _words!,
      TutorConfig(childAge: childAge, confidenceThreshold: threshold),
    );
    final focusedJson = [
      for (final r in focused) {'label': r.label, 'score': r.confidence},
    ];
    return jsonEncode(switch (gate.decide(focused)) {
      SayWord(:final entry, :final confidence) => {
        'decision': 'word',
        'id': entry.id,
        'arabic': entry.arabic,
        'english': entry.english,
        'root': entry.root,
        'related': childAge >= 6 ? entry.relatedWords : <String>[],
        'confidence': confidence,
        'focused': focusedJson,
      },
      SayRetry(:final reason) => {
        'decision': 'retry',
        'reason': reason.name,
        'phrase': SafePhrase.tryAnother.arabic,
        'focused': focusedJson,
      },
    });
  } on Object catch (error) {
    return jsonEncode({'decision': 'error', 'message': '$error'});
  }
}

Detection _detection(Map<String, dynamic> json) {
  final box = json['box'] as Map<String, dynamic>;
  double n(String key) => (box[key] as num).toDouble();
  return Detection(
    json['label'] as String,
    (json['score'] as num).toDouble(),
    BoundingBox(
      top: n('top'),
      left: n('left'),
      bottom: n('bottom'),
      right: n('right'),
    ),
  );
}
