/// The engine's only contact with hardware. Each platform (phone, RK3566
/// board, tests) supplies its own implementation of these interfaces.
///
/// Safety rule 3 is built into the shapes here: a [Frame] can be wiped, and
/// the [Listener] returns only whether the child spoke, never the audio.
library;

import 'dart:typed_data';

/// One camera image, held only in memory.
///
/// The engine calls [wipe] after every turn, whatever happened. Adapters must
/// never write a frame to storage.
class Frame {
  Frame(this._pixels, {required this.width, required this.height});

  final Uint8List _pixels;
  final int width;
  final int height;
  bool _wiped = false;

  /// The image bytes. Throws once the frame is wiped.
  Uint8List get pixels {
    if (_wiped) throw StateError('frame was wiped');
    return _pixels;
  }

  bool get isWiped => _wiped;

  /// Overwrites the image with zeros. Safe to call more than once.
  void wipe() {
    _pixels.fillRange(0, _pixels.length, 0);
    _wiped = true;
  }
}

abstract interface class Camera {
  /// Takes one picture for the current turn.
  Future<Frame> capture();
}

/// One guess from the vision model.
final class Recognition {
  const Recognition(this.label, this.confidence)
    : assert(confidence >= 0 && confidence <= 1);

  /// The model's label, for example `cup`.
  final String label;

  /// 0.0 to 1.0.
  final double confidence;

  @override
  String toString() => '$label ${confidence.toStringAsFixed(2)}';
}

abstract interface class Recognizer {
  /// Guesses what is in [frame], most likely first or in any order.
  Future<List<Recognition>> recognize(Frame frame);
}

abstract interface class Speaker {
  /// Plays a recorded clip from the content pack, for example
  /// `audio/ar/cup.opus`.
  Future<void> play(String audioPath);
}

/// What the microphone adapter reports. Deliberately no audio data.
final class HeardResult {
  const HeardResult({required this.speechDetected});

  const HeardResult.silence() : speechDetected = false;

  const HeardResult.speech() : speechDetected = true;

  final bool speechDetected;
}

abstract interface class Listener {
  /// Listens for the child repeating the word, for at most [timeout]. The
  /// adapter discards the audio before returning.
  Future<HeardResult> listen({required Duration timeout});
}

/// Time source, so tests can move the clock.
abstract interface class Clock {
  DateTime now();
}

final class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}
