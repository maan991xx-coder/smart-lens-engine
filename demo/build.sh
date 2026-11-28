#!/usr/bin/env sh
# Rebuilds demo/engine.js from the Dart engine. Run from the repository root.
set -eu
cd packages/engine
dart pub get
dart compile js -O2 --no-source-maps -o ../../demo/engine.js tool/demo_bridge.dart
rm -f ../../demo/engine.js.deps
