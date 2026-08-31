import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Downloaded photo bytes plus the [Alignment] that keeps the detected face
/// centered when the image is cropped with `BoxFit.cover`.
class DriverPhoto {
  final Uint8List bytes;
  final Alignment alignment;

  const DriverPhoto(this.bytes, this.alignment);
}

/// Downloads [imageUrl] once and runs face detection on the same bytes, so
/// callers can render via `Image.memory` without a second fetch — avoiding a
/// visible re-center jump once alignment resolves. Returns null if the image
/// itself couldn't be downloaded; alignment falls back to [Alignment.center]
/// if no face is found or detection fails.
Future<DriverPhoto?> loadDriverPhoto(String imageUrl) async {
  final Uint8List bytes;
  try {
    final response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode != 200) return null;
    bytes = response.bodyBytes;
  } catch (_) {
    return null;
  }

  return DriverPhoto(bytes, await _detectFaceAlignment(bytes));
}

Future<Alignment> _detectFaceAlignment(Uint8List bytes) async {
  File? tempFile;
  FaceDetector? faceDetector;
  try {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final imageWidth = frame.image.width.toDouble();
    final imageHeight = frame.image.height.toDouble();
    frame.image.dispose();

    final tempDir = await getTemporaryDirectory();
    tempFile = File('${tempDir.path}/face_detect_${DateTime.now().microsecondsSinceEpoch}.jpg');
    await tempFile.writeAsBytes(bytes);

    faceDetector = FaceDetector(options: FaceDetectorOptions());
    final faces = await faceDetector.processImage(InputImage.fromFilePath(tempFile.path));
    if (faces.isEmpty) return Alignment.center;

    final largestFace = faces.reduce(
      (a, b) => _area(a.boundingBox) >= _area(b.boundingBox) ? a : b,
    );
    final box = largestFace.boundingBox;
    final centerX = box.left + box.width / 2;
    final centerY = box.top + box.height / 2;

    final alignX = ((centerX / imageWidth) * 2 - 1).clamp(-1.0, 1.0);
    final alignY = ((centerY / imageHeight) * 2 - 1).clamp(-1.0, 1.0);
    return Alignment(alignX, alignY);
  } catch (_) {
    return Alignment.center;
  } finally {
    await faceDetector?.close();
    if (tempFile != null && await tempFile.exists()) {
      await tempFile.delete();
    }
  }
}

double _area(Rect rect) => rect.width * rect.height;
