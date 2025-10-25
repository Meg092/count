import 'package:flutter/services.dart';

class BackgroundHelper {
  static Uint8List? _defaultBackground;
  static List<Uint8List>? _presetBackgrounds;

  static Future<Uint8List> loadAssetAsBytes(String assetPath) async {
    final ByteData data = await rootBundle.load(assetPath);
    return data.buffer.asUint8List();
  }

  static Future<Uint8List> getDefaultBackground() async {
    _defaultBackground ??= await loadAssetAsBytes('assets/bg/1.png');
    return _defaultBackground!;
  }

  static Future<List<Uint8List>> loadPresetBackgrounds() async {
    if (_presetBackgrounds != null) {
      return _presetBackgrounds!;
    }

    _presetBackgrounds = [];
    for (int i = 1; i <= 8; i++) {
      final bytes = await loadAssetAsBytes('assets/bg/$i.png');
      _presetBackgrounds!.add(bytes);
    }

    return _presetBackgrounds!;
  }

  static void clearCache() {
    _defaultBackground = null;
    _presetBackgrounds = null;
  }
}
