import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:zxing2/qrcode.dart';

class BarcodeHelper {
  static bool get isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static Future<String?> scanBarcodeMobile() async {
    if (!isMobile) return null;
    final controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      facing: CameraFacing.back,
    );
    // This is a placeholder API usage spot; real UI integration needed in screen
    await controller.start();
    await Future.delayed(const Duration(milliseconds: 300));
    await controller.stop();
    return null;
  }

  static String? decodeImageBytes(List<int> bytes) {
    try {
      final luminanceSource = RGBLuminanceSource(bytes, 0, 0);
      final bitmap = BinaryBitmap(HybridBinarizer(luminanceSource));
      final reader = QRCodeReader();
      final result = reader.decode(bitmap);
      return result.text;
    } catch (_) {
      return null;
    }
  }
}
