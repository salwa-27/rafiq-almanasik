
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TtsService {
  static final FlutterTts _tts = FlutterTts();
  static bool _ready = false;

  static const List<double> availableSpeeds = [
    0.25,
    0.50,
    1.0,
    1.50,
    2.0,
  ];

  static final ValueNotifier<double> speedNotifier =
      ValueNotifier<double>(1.0);

  static double get speed => speedNotifier.value;

  static Future<void> init() async {
    if (_ready) return;

    final prefs = await SharedPreferences.getInstance();
    final savedSpeed = prefs.getDouble('tts_speed') ?? 1.0;

    speedNotifier.value = availableSpeeds.contains(savedSpeed)
        ? savedSpeed
        : 1.0;

    await _tts.awaitSpeakCompletion(true);

    _ready = true;
  }

  static double get _speechRate {
    return (0.5 * speed).clamp(0.0, 1.0).toDouble();
  }

  static Future<void> setSpeed(double value) async {
    if (!availableSpeeds.contains(value)) return;

    await init();

    speedNotifier.value = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('tts_speed', value);

    await _tts.setSpeechRate(_speechRate);
  }

  static Future<void> speak(
    String text, {
    String? language,
  }) async {
    if (text.trim().isEmpty) return;

    final locale = switch (language) {
      'en' => 'en-US',
      'ur' => 'ur-PK',
      _ => 'ar-SA',
    };

    try {
      await init();
      await _tts.stop();
      await _tts.setLanguage(locale);

      await _tts.setSpeechRate(_speechRate);

      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
      await _tts.speak(text);
    } catch (error) {
      assert(() {
        print('TTS failed for $locale: $error');
        return true;
      }());
    }
  }

  static Future<void> stop() => _tts.stop();
}
