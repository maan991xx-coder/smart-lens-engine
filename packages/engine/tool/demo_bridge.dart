/// Owner's try-it page: exposes the real safety gate and phrases to the
/// browser.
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

@JS('smartLensPhrase')
external set _smartLensPhrase(JSFunction value);

@JS('smartLensQuest')
external set _smartLensQuest(JSFunction value);

final _phrases = PhrasePicker();

String? _loadedSource;
ReviewIgnoringWordSource? _words;
List<LexiconEntry>? _all;

void main() {
  _smartLensDecide = _decide.toJS;
  _smartLensPhrase = _phrase.toJS;
  _smartLensQuest = _questFor.toJS;
}

/// The next object for the look-for game, as JSON, or "null".
String _questFor(String lexiconJson, int childAge, String exclude) {
  _load(lexiconJson);
  final next = WordQuest.pick(
    _all!,
    childAge: childAge,
    exclude: exclude.isEmpty ? null : exclude,
  );
  if (next == null) return 'null';
  return jsonEncode({
    'id': next.id,
    'arabic': next.arabic,
    'english': next.english,
    'invite': _phrases.next(PhraseKind.questInvite).arabic,
  });
}

void _load(String lexiconJson) {
  if (identical(lexiconJson, _loadedSource)) return;
  final lexicon = Lexicon.fromJsonString(lexiconJson);
  _words = ReviewIgnoringWordSource(lexicon);
  _all = lexicon.entries;
  _loadedSource = lexiconJson;
}

/// One phrase of the kind named [kind] (a `PhraseKind` name), rotating.
String _phrase(String kind) =>
    _phrases.next(PhraseKind.values.byName(kind)).arabic;

/// [detectionsJson] is a list of `{label, score, box: {top, left, bottom,
/// right}}` in normalized coordinates. Returns the gate's decision as JSON.
String _decide(
  String lexiconJson,
  String detectionsJson,
  int childAge,
  double threshold,
) {
  try {
    _load(lexiconJson);
    final detections = [
      for (final d in jsonDecode(detectionsJson) as List<dynamic>)
        _detection(d as Map<String, dynamic>),
    ];
    final focused = DetectionFocus.focus(detections);
    final mainBox = DetectionFocus.main(detections)?.box;
    final box = mainBox == null
        ? null
        : {
            'top': mainBox.top,
            'left': mainBox.left,
            'bottom': mainBox.bottom,
            'right': mainBox.right,
          };
    final gate = SafetyGate(
      _words!,
      TutorConfig(childAge: childAge, confidenceThreshold: threshold),
    );
    final focusedJson = [
      for (final r in focused) {'label': r.label, 'score': r.confidence},
    ];
    final top = focused.isEmpty
        ? null
        : focused.reduce((a, b) => a.confidence >= b.confidence ? a : b).label;
    return jsonEncode(switch (gate.decide(focused)) {
      SayWord(:final entry, :final confidence, :final caution) => {
        'decision': 'word',
        'id': entry.id,
        'intro': _phrases
            .next(
              entry.gender == Gender.masculine
                  ? PhraseKind.thisMasculine
                  : PhraseKind.thisFeminine,
            )
            .arabic,
        'caution': caution ? _phrases.next(PhraseKind.caution).arabic : null,
        'invite': _phrases.next(PhraseKind.repeatInvite).arabic,
        'sentences': [for (final s in entry.sentences) s.arabic],
        'box': box,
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
        'kind': TutorSession.guidanceFor(reason).name,
        'phrase': _phrases.next(TutorSession.guidanceFor(reason)).arabic,
        'top': top,
        'box': box,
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
