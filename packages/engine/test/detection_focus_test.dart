import 'package:smart_lens_engine/smart_lens_engine.dart';
import 'package:test/test.dart';

const centre = BoundingBox(top: 0.3, left: 0.3, bottom: 0.7, right: 0.7);
const corner = BoundingBox(top: 0, left: 0, bottom: 0.2, right: 0.2);

void main() {
  test('keeps objects under the centre of the picture', () {
    final recs = DetectionFocus.focus([const Detection('cup', 0.7, centre)]);
    expect(recs.single.label, 'cup');
    expect(recs.single.confidence, 0.7);
  });

  test('the whole picture counts: an object in the corner is seen', () {
    final recs = DetectionFocus.focus([const Detection('book', 0.9, corner)]);
    expect(recs.single.label, 'book');
  });

  test('the main object is the most confident one', () {
    final recs = DetectionFocus.focus([
      const Detection('cup', 0.6, centre),
      const Detection('book', 0.9, corner),
    ]);
    expect(recs.map((r) => r.label), ['book']);
  });

  test('size and the middle break a near-tie', () {
    const big = BoundingBox(top: 0.1, left: 0.1, bottom: 0.9, right: 0.9);
    final main = DetectionFocus.main([
      const Detection('book', 0.72, corner),
      const Detection('tv', 0.70, big),
    ]);
    expect(main!.label, 'tv');
  });

  test('competing labels on the same object are kept for the gate', () {
    const almostCentre = BoundingBox(
      top: 0.32,
      left: 0.3,
      bottom: 0.72,
      right: 0.7,
    );
    final recs = DetectionFocus.focus([
      const Detection('couch', 0.74, centre),
      const Detection('bed', 0.53, almostCentre),
      const Detection('book', 0.5, corner),
    ]);
    expect(recs.map((r) => r.label), unorderedEquals(['couch', 'bed']));
  });

  test('a blocked object is never the main object', () {
    expect(DetectionFocus.main([const Detection('gun', 0.9, centre)]), isNull);
  });

  test('keeps blocked objects wherever they are', () {
    final recs = DetectionFocus.focus([
      const Detection('cup', 0.7, centre),
      const Detection('gun', 0.4, corner),
    ]);
    expect(recs.map((r) => r.label), containsAll(['cup', 'gun']));
  });

  test('a person in the corner is ignored beside a clearer object', () {
    final recs = DetectionFocus.focus([
      const Detection('cup', 0.95, centre),
      const Detection('person', 0.4, corner),
    ]);
    expect(recs.map((r) => r.label), ['cup']);
  });

  test('a blocked object in the corner makes the gate stay silent', () {
    final recs = DetectionFocus.focus([
      const Detection('cup', 0.95, centre),
      const Detection('gun', 0.4, corner),
    ]);
    final gate = SafetyGate(_AllWords(), TutorConfig(childAge: 4));
    expect(gate.decide(recs), isA<SayRetry>());
  });

  test('merges repeated boxes of one label, keeping the best score', () {
    final recs = DetectionFocus.focus([
      const Detection('cup', 0.6, centre),
      const Detection('cup', 0.8, centre),
    ]);
    expect(recs.single.confidence, 0.8);
  });

  test('box edges count as inside', () {
    const edge = BoundingBox(top: 0.5, left: 0.5, bottom: 0.9, right: 0.9);
    expect(edge.contains(0.5, 0.5), isTrue);
    expect(corner.contains(0.5, 0.5), isFalse);
  });
}

class _AllWords implements WordSource {
  @override
  LexiconEntry? approvedForLabel(String visionLabel, {required int childAge}) =>
      null;
}
