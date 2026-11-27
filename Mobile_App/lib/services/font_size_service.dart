
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FontSizeService {
  static const List<int> availableSizes = [
    0,
    10,
    20,
    30,
    40,
    50,
    60,
  ];

  static final ValueNotifier<int> sizeNotifier =
      ValueNotifier<int>(0);

  static int get size => sizeNotifier.value;

  static double get scale => 1.0 + (size / 100);

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();

    final savedSize = prefs.getInt('app_font_size') ?? 0;

    sizeNotifier.value = availableSizes.contains(savedSize)
        ? savedSize
        : 0;
  }

  static Future<void> setSize(int value) async {
    if (!availableSizes.contains(value)) return;

    sizeNotifier.value = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('app_font_size', value);
  }
}
