# Recognition evaluation

Measures, on real photos, how often the device would name an object correctly, stay silent, or name
it **wrongly**, at each confidence threshold. The threshold we ship is the one with the most correct
names and zero wrong ones.

## Model

[MediaPipe EfficientDet-Lite2](https://storage.googleapis.com/mediapipe-models/object_detector/efficientdet_lite2/float32/latest/efficientdet_lite2.tflite)
(float32, 23 MB, Apache-2.0, 80 COCO object labels). On the first household photos it named the
sofa, TV and fridge correctly where Lite0 called the sofa a bed. Lite0 works with the same script if
a device is too slow for Lite2. Chosen because its license allows a commercial
product, it runs on phones through TFLite and on the RK3566 NPU after conversion, and it detects
people, so the safety gate can stay silent when someone is in the picture. The model file is not
committed.

## Photos

One sub-folder per expected vision label, plus `_none` for things the device must not name:

```
photos/
  cup/
  book/
  sports ball/
  _none/
```

Photos of objects that are not in the lexicon are counted as photos to stay silent on. Never use
photos that show people's faces; a person in a photo makes the device stay silent anyway.

## Run

```sh
python -m venv .venv && .venv/bin/pip install -r requirements.txt
curl -LO https://storage.googleapis.com/mediapipe-models/object_detector/efficientdet_lite2/float32/latest/efficientdet_lite2.tflite
.venv/bin/python run_detector.py --model efficientdet_lite2.tflite --photos photos --out detections.json

cd ../../packages/engine
dart run smart_lens_engine:evaluate_recognition ../../tools/recognition_eval/detections.json ../../content/lexicon.json 4
```

The detector decodes the raw EfficientDet outputs itself (anchors, sigmoid scores, per-class
non-maximum suppression). The phone and board adapters will reuse the same steps, checked against
this script's output.
