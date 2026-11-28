/// Fake hardware for driving a [TutorSession] in tests.
library;

import 'dart:typed_data';

import 'package:smart_lens_engine/smart_lens_engine.dart';

class FakeCamera implements Camera {
  final List<Frame> captured = [];
  Object? failWith;

  @override
  Future<Frame> capture() async {
    if (failWith != null) throw failWith!;
    final frame = Frame(
      Uint8List.fromList(List.filled(12, 7)),
      width: 2,
      height: 2,
    );
    captured.add(frame);
    return frame;
  }
}

class FakeRecognizer implements Recognizer {
  List<Recognition> next = const [];
  Object? failWith;
  bool frameWasReadable = false;

  @override
  Future<List<Recognition>> recognize(Frame frame) async {
    frameWasReadable = frame.pixels.isNotEmpty;
    if (failWith != null) throw failWith!;
    return next;
  }
}

class FakeSpeaker implements Speaker {
  final List<String> played = [];
  Object? failWith;

  /// Checked at each play: was every captured frame already wiped?
  final List<bool> framesWipedWhenSpeaking = [];
  FakeCamera? camera;

  @override
  Future<void> play(String audioPath) async {
    if (camera != null) {
      framesWipedWhenSpeaking.add(camera!.captured.every((f) => f.isWiped));
    }
    if (failWith != null) throw failWith!;
    played.add(audioPath);
  }
}

class FakeListener implements Listener {
  HeardResult next = const HeardResult.speech();
  Duration? lastTimeout;

  @override
  Future<HeardResult> listen({required Duration timeout}) async {
    lastTimeout = timeout;
    return next;
  }
}

class FakeClock implements Clock {
  FakeClock(this.current);

  DateTime current;

  void advance(Duration by) => current = current.add(by);

  @override
  DateTime now() => current;
}
