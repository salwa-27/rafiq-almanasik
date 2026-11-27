
import 'package:flutter/material.dart';

import '../services/app_language.dart';
import '../services/tts_service.dart';
import '../services/font_size_service.dart';

class AccessibilityControls extends StatelessWidget {
  const AccessibilityControls({super.key});

  static const Color gold = Color(0xFF94743F);
  static const Color darkGold = Color(0xFF59472E);

  String localNumber(String value, String lang) {
    const english = '0123456789';
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    const urdu = '۰۱۲۳۴۵۶۷۸۹';

    if (lang == 'en') return value;

    final digits = lang == 'ur' ? urdu : arabic;

    for (int i = 0; i < english.length; i++) {
      value = value.replaceAll(english[i], digits[i]);
    }

    return value
        .replaceAll('.', '٫')
        .replaceAll('%', '٪');
  }

  String speedLabel(double value, String lang) {
    String label;

    if (value == 1.0 || value == 2.0) {
      label = value.toInt().toString();
    } else {
      label = value.toStringAsFixed(2);
    }

    return localNumber(label, lang);
  }

  String sizeLabel(int value, String lang) {
    return localNumber('$value%', lang);
  }

  Widget control<T>({
    required IconData icon,
    required T selected,
    required List<T> values,
    required String Function(T) label,
    required ValueChanged<T> onSelected,
    required String tooltip,
  }) {
    return PopupMenuButton<T>(
      tooltip: tooltip,
      initialValue: selected,
      onSelected: onSelected,
      position: PopupMenuPosition.under,
      color: const Color(0xF0FFF9ED),
      surfaceTintColor: Colors.transparent,
      elevation: 4,
      constraints: const BoxConstraints(
        minWidth: 105,
        maxWidth: 150,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(
          color: Color(0xFFCEBC99),
        ),
      ),
      itemBuilder: (context) {
        return values.map((value) {
          final bool active = value == selected;

          return PopupMenuItem<T>(
            value: value,
            height: 44,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 6,
              ),
              decoration: BoxDecoration(
                color: active
                    ? gold
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                label(value),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: active
                      ? Colors.white
                      : darkGold,
                ),
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xBFFFFFFF),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: const Color(0xFFC4AF89),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 19,
              color: gold,
            ),
            const SizedBox(width: 4),
            Text(
              label(selected),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: darkGold,
              ),
            ),
            const SizedBox(width: 2),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: gold,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: AppLanguage.languageNotifier,
      builder: (context, language, _) {
        final String lang = AppLanguage.currentLanguage;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder<double>(
              valueListenable: TtsService.speedNotifier,
              builder: (context, speed, _) {
                return control<double>(
                  icon: Icons.volume_up_rounded,
                  selected: speed,
                  values: TtsService.availableSpeeds,
                  label: (value) =>
                      speedLabel(value, lang),
                  onSelected: (value) async {
                    await TtsService.setSpeed(value);
                  },
                  tooltip: lang == 'ar'
                      ? 'سرعة الصوت'
                      : lang == 'ur'
                          ? 'آواز کی رفتار'
                          : 'Voice speed',
                );
              },
            ),
            const SizedBox(width: 6),
            ValueListenableBuilder<int>(
              valueListenable: FontSizeService.sizeNotifier,
              builder: (context, size, _) {
                return control<int>(
                  icon: Icons.text_fields_rounded,
                  selected: size,
                  values: FontSizeService.availableSizes,
                  label: (value) =>
                      sizeLabel(value, lang),
                  onSelected: (value) async {
                    await FontSizeService.setSize(value);
                  },
                  tooltip: lang == 'ar'
                      ? 'حجم الخط'
                      : lang == 'ur'
                          ? 'متن کا سائز'
                          : 'Text size',
                );
              },
            ),
          ],
        );
      },
    );
  }
}
