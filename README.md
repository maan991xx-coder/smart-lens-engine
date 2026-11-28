# Smart Lens Engine — محرك العدسة الذكية

The offline, child-safe software engine for **Smart Lens (المعلم الذكي)**: a handheld that names
everyday objects in Arabic for children aged 3+. The child points the lens at an object, the device
says its name with full diacritics, the child repeats it, and the device praises them.

**Try it:** [maan991xx-coder.github.io/smart-lens-engine/demo/](https://maan991xx-coder.github.io/smart-lens-engine/demo/)
(for the project team, not for children: it shows draft words that no teacher has reviewed yet).

Read [SAFETY.md](SAFETY.md) first. Every design choice in this repository follows from it.

## How it fits together

- **Engine core** (`packages/engine`) — pure Dart, no network, no runtime dependencies. Holds the
  reviewed lexicon, the safety gate and the session state machine.
- **Adapters** (later) — camera, vision model, audio. TFLite on phones, RKNN on the RK3566 board.
- **Evaluation** (`tools/recognition_eval`, `package:smart_lens_engine/evaluation.dart`) — measures
  recognition on real photos to choose the confidence threshold.
- **Try-it page** (`demo/`) — camera or photo in the browser, the same detector, and the real
  `DetectionFocus` and `SafetyGate` compiled to JavaScript (`packages/engine/tool/demo_bridge.dart`).
  Rebuild with `demo/build.sh`. Nothing leaves the browser.
  It speaks with pre-made clips in an interim female voice (`demo/audio/`, Nour from Inworld TTS,
  listed in `demo/audio/clips.json`). A line with no clip falls back to the browser voice.
  The team's own recordings replace these clips.
- **App shell** (later) — a Flutter app for Android first, then the same engine on the device.
- **Content** (`content/`) — the lexicon as reviewable JSON. A teacher approves each word.

## Build plan

| Step | What | Status |
|------|------|--------|
| 0 | Repository, safety rules, CI | done |
| 1 | Content pack format, Arabic diacritics validator, seed lexicon | done (seed awaits review) |
| 2 | Engine state machine and safety gate, with fake camera and microphone | done |
| 3 | Object recognition: model chosen, detection focus, evaluation tools, try-it page | tools done, measuring needs close-up photos |
| 4 | Audio: recorded words, listening for the child's repeat | |
| 5 | Android app shell, parent gate, session limits | |
| 6 | Field test with 3–5 children, with parents' consent | |
| 7 | Pronunciation scoring research | |
| 8 | Port to the RK3566 board | |

## Working on the engine

```sh
cd packages/engine
dart pub get
dart test
dart analyze
dart run smart_lens_engine:validate_content ../../content/lexicon.json
```

## Reviewing content

Each entry in `content/lexicon.json` starts as `"review": {"status": "draft"}` and is never shown to a
child. To approve one, a reviewer checks the diacritics, root and related words, adds the recorded
audio path, and sets:

```json
"review": {"status": "approved", "reviewer": "<name>", "date": "YYYY-MM-DD"}
```

The validator in CI refuses the whole pack if any entry breaks a rule.
