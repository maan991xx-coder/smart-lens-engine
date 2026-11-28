"""Run the object detector over a folder of photos and save its detections.

Offline evaluation tool, never shipped on the device. The engine's Dart
evaluator reads the JSON this writes (see packages/engine/bin/evaluate_recognition.dart).

Photos are grouped by expected answer, one sub-folder per vision label:

    photos/
      cup/        img1.jpg ...
      book/       ...
      _none/      photos of things the device must NOT name

Usage:
    python run_detector.py --model efficientdet_lite2.tflite --photos photos/ --out detections.json

Model: MediaPipe EfficientDet-Lite2 (float32), Apache-2.0, COCO labels.
https://storage.googleapis.com/mediapipe-models/object_detector/efficientdet_lite2/float32/latest/efficientdet_lite2.tflite
"""

from __future__ import annotations

import argparse
import json
import math
import sys
import zipfile
from pathlib import Path

import numpy as np
from PIL import Image, ImageOps
from ai_edge_litert.interpreter import Interpreter

MIN_LEVEL, MAX_LEVEL = 3, 7
ANCHOR_SCALE = 4.0
SCALES = [2 ** (i / 3) for i in range(3)]
ASPECTS = [(1.0, 1.0), (1.4, 0.7), (0.7, 1.4)]
MIN_SCORE = 0.1
NMS_IOU = 0.5
MAX_DETECTIONS = 20
PHOTO_SUFFIXES = {".jpg", ".jpeg", ".png", ".webp"}


def anchors(image_size: int) -> np.ndarray:
    """EfficientDet anchors as (cy, cx, h, w) in pixels, level by level."""
    out = []
    for level in range(MIN_LEVEL, MAX_LEVEL + 1):
        stride = 2 ** level
        size = math.ceil(image_size / stride)
        for y in range(size):
            for x in range(size):
                cy, cx = (y + 0.5) * stride, (x + 0.5) * stride
                for scale in SCALES:
                    for ax, ay in ASPECTS:
                        base = ANCHOR_SCALE * stride * scale
                        out.append((cy, cx, base * ay, base * ax))
    return np.asarray(out, dtype=np.float32)


def iou(box: np.ndarray, others: np.ndarray) -> np.ndarray:
    y0 = np.maximum(box[0], others[:, 0])
    x0 = np.maximum(box[1], others[:, 1])
    y1 = np.minimum(box[2], others[:, 2])
    x1 = np.minimum(box[3], others[:, 3])
    inter = np.clip(y1 - y0, 0, None) * np.clip(x1 - x0, 0, None)
    area = lambda b: (b[..., 2] - b[..., 0]) * (b[..., 3] - b[..., 1])
    return inter / (area(box) + area(others) - inter + 1e-9)


class Detector:
    def __init__(self, model_path: Path) -> None:
        self.labels = zipfile.ZipFile(model_path).read("labels.txt").decode().splitlines()
        self.interpreter = Interpreter(model_path=str(model_path))
        self.interpreter.allocate_tensors()
        self.input = self.interpreter.get_input_details()[0]["index"]
        outputs = self.interpreter.get_output_details()
        self.scores_out = next(o["index"] for o in outputs if o["shape"][-1] == len(self.labels))
        self.boxes_out = next(o["index"] for o in outputs if o["shape"][-1] == 4)
        # Lite0 takes 320x320 pictures, Lite2 448x448: read it from the model.
        self.size = int(self.interpreter.get_input_details()[0]["shape"][1])
        self.anchors = anchors(self.size)

    def detect(self, path: Path) -> list[dict]:
        image = ImageOps.exif_transpose(Image.open(path)).convert("RGB")
        resized = image.resize((self.size, self.size), Image.BILINEAR)
        pixels = np.asarray(resized, dtype=np.float32)[None] / 127.5 - 1.0
        self.interpreter.set_tensor(self.input, pixels)
        self.interpreter.invoke()
        probabilities = self.interpreter.get_tensor(self.scores_out)[0]
        deltas = self.interpreter.get_tensor(self.boxes_out)[0]

        # The MediaPipe model applies the sigmoid inside the graph, so these
        # are already probabilities. Applying it again squashes every score
        # into 0.5-0.73 and hides the real confidence.
        if probabilities.min() < 0.0 or probabilities.max() > 1.0:
            raise ValueError("expected class probabilities in [0, 1] from the model")
        scores = probabilities
        best_class = scores.argmax(axis=1)
        best_score = scores.max(axis=1)
        keep = best_score >= MIN_SCORE

        a = self.anchors[keep]
        d = deltas[keep]
        cy = d[:, 0] * a[:, 2] + a[:, 0]
        cx = d[:, 1] * a[:, 3] + a[:, 1]
        h = np.exp(d[:, 2]) * a[:, 2]
        w = np.exp(d[:, 3]) * a[:, 3]
        boxes = np.stack([cy - h / 2, cx - w / 2, cy + h / 2, cx + w / 2], axis=1) / self.size
        boxes = np.clip(boxes, 0.0, 1.0)

        order = np.argsort(-best_score[keep])
        boxes, classes, conf = boxes[order], best_class[keep][order], best_score[keep][order]

        detections: list[dict] = []
        taken = np.zeros(len(order), dtype=bool)
        for i in range(len(order)):
            if taken[i]:
                continue
            same = classes == classes[i]
            overlap = iou(boxes[i], boxes) >= NMS_IOU
            taken |= same & overlap
            label = self.labels[classes[i]]
            if label == "???":
                continue
            top, left, bottom, right = (round(float(v), 4) for v in boxes[i])
            detections.append({
                "label": label,
                "score": round(float(conf[i]), 4),
                "box": {"top": top, "left": left, "bottom": bottom, "right": right},
            })
            if len(detections) == MAX_DETECTIONS:
                break
        return detections


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--model", type=Path, required=True)
    parser.add_argument("--photos", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()

    detector = Detector(args.model)
    samples = []
    for folder in sorted(p for p in args.photos.iterdir() if p.is_dir()):
        for photo in sorted(folder.iterdir()):
            if photo.suffix.lower() not in PHOTO_SUFFIXES:
                continue
            samples.append({
                "photo": f"{folder.name}/{photo.name}",
                "expected": folder.name,
                "detections": detector.detect(photo),
            })

    args.out.write_text(json.dumps({"model": args.model.name, "samples": samples}, indent=1))
    print(f"{len(samples)} photos -> {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
