
import 'package:flutter/material.dart';

import '../services/app_language.dart';
import '../services/tts_service.dart';
import '../theme/app_style.dart';
import '../widgets/accessibility_controls.dart';

import 'umrah_map_page.dart';
import 'hajj_map_page.dart';

class ChooseRitualPage extends StatefulWidget {
  const ChooseRitualPage({super.key});

  @override
  State<ChooseRitualPage> createState() =>
      _ChooseRitualPageState();
}

class _ChooseRitualPageState
    extends State<ChooseRitualPage> {
  static const Map<String, Map<String, String>> texts = {
    'ar': {
      'title': 'اختيار الشعيرة',
      'umrah': 'عمرة',
      'hajj': 'حج',
      'back': 'رجوع',
    },
    'en': {
      'title': 'Choose Ritual',
      'umrah': 'Umrah',
      'hajj': 'Hajj',
      'back': 'Back',
    },
    'ur': {
      'title': 'عبادت منتخب کریں',
      'umrah': 'عمرہ',
      'hajj': 'حج',
      'back': 'واپس',
    },
  };

  String get lang {
    final current = AppLanguage.currentLanguage;
    return texts.containsKey(current) ? current : 'ar';
  }

  String tr(String key) {
    return texts[lang]?[key] ?? texts['ar']![key]!;
  }

  void speak(String key) {
    TtsService.speak(
      tr(key),
      language: lang,
    );
  }

  void openUmrah() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const UmrahMapPage(),
      ),
    );
  }

  void openHajj() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HajjMapPage(),
      ),
    );
  }

  Widget soundButton(
    String key, {
    double size = 42,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: Colors.white,
        elevation: 2,
        shape: const CircleBorder(
          side: BorderSide(
            color: AppStyle.gold,
            width: 1,
          ),
        ),
        child: IconButton(
          padding: EdgeInsets.zero,
          tooltip: lang == 'en'
              ? 'Listen'
              : lang == 'ur'
                  ? 'سنیں'
                  : 'استمع',
          onPressed: () => speak(key),
          icon: Icon(
            Icons.volume_up_rounded,
            size: size * 0.48,
            color: AppStyle.green,
          ),
        ),
      ),
    );
  }

  Widget titleWidget(double width) {
    final fontSize = width < 400
        ? 24.0
        : width < 700
            ? 32.0
            : 43.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            tr('title'),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppStyle.green,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              shadows: const [
                Shadow(
                  color: Colors.white,
                  blurRadius: 8,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        soundButton(
          'title',
          size: width < 400 ? 38 : 44,
        ),
      ],
    );
  }

  Widget backButton(bool isRtl) {
    return Material(
      color: Colors.white.withValues(alpha: 0.95),
      elevation: 3,
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tr('back'),
        onPressed: () => Navigator.pop(context),
        icon: Icon(
          isRtl
              ? Icons.arrow_forward
              : Icons.arrow_back,
          color: AppStyle.green,
        ),
      ),
    );
  }

  // سهم الرجوع وأزرار سرعة الصوت وتكبير الخط.
  Widget topControls(bool isRtl) {
    return Row(
      children: [
        backButton(isRtl),

        const SizedBox(width: 12),

        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: const FittedBox(
              fit: BoxFit.scaleDown,
              child: AccessibilityControls(),
            ),
          ),
        ),
      ],
    );
  }

  Widget ritualLabel({
    required String keyName,
    required VoidCallback onTap,
    required double fontSize,
    double soundSize = 42,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: InkWell(
            onTap: onTap,
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Text(
                tr(keyName),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppStyle.green,
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  shadows: const [
                    Shadow(
                      color: Colors.white,
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        soundButton(
          keyName,
          size: soundSize,
        ),
      ],
    );
  }

  Widget ritualCard(
    String keyName,
    VoidCallback onTap,
  ) {
    return AspectRatio(
      aspectRatio: 1.8,
      child: Material(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(25),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/$keyName-card.png',
              fit: BoxFit.contain,
            ),

            InkWell(
              onTap: onTap,
            ),

            PositionedDirectional(
              top: 8,
              start: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(
                    alpha: 0.88,
                  ),
                  borderRadius:
                      BorderRadius.circular(25),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: ritualLabel(
                    keyName: keyName,
                    onTap: onTap,
                    fontSize: 24,
                    soundSize: 38,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable:
          AppLanguage.languageNotifier,
      builder: (
        context,
        selectedLanguage,
        _,
      ) {
        final isRtl =
            selectedLanguage != 'en';

        return Directionality(
          textDirection: isRtl
              ? TextDirection.rtl
              : TextDirection.ltr,

          child: Scaffold(
            backgroundColor:
                const Color(0xFFF8F3E8),

            body: Stack(
              fit: StackFit.expand,
              children: [
                // خلفية صفحة اختيار الشعيرة.
                Image.asset(
                  'assets/images/choose-bg.png',
                  fit: BoxFit.cover,
                ),

                SafeArea(
                  child: LayoutBuilder(
                    builder: (
                      context,
                      constraints,
                    ) {
                      final width =
                          constraints.maxWidth;

                      final wide =
                          width >= 700 &&
                          width >
                              constraints.maxHeight;

                      return Column(
                        children: [
                          // الجزء العلوي من الصفحة.
                          Padding(
                            padding:
                                const EdgeInsets
                                    .symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            child: Column(
                              children: [
                                topControls(isRtl),

                                const SizedBox(
                                  height: 16,
                                ),

                                titleWidget(width),
                              ],
                            ),
                          ),

                          // بطاقات الحج والعمرة.
                          Expanded(
                            child:
                                SingleChildScrollView(
                              padding:
                                  const EdgeInsets.all(
                                20,
                              ),

                              child: Center(
                                child: ConstrainedBox(
                                  constraints:
                                      BoxConstraints(
                                    maxWidth: wide
                                        ? 1100
                                        : 500,
                                  ),

                                  child: wide
                                      ? Row(
                                          textDirection:
                                              TextDirection
                                                  .ltr,
                                          children: [
                                            Expanded(
                                              child:
                                                  ritualCard(
                                                'umrah',
                                                openUmrah,
                                              ),
                                            ),

                                            const SizedBox(
                                              width: 20,
                                            ),

                                            Expanded(
                                              child:
                                                  ritualCard(
                                                'hajj',
                                                openHajj,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Column(
                                          children: [
                                            ritualCard(
                                              'umrah',
                                              openUmrah,
                                            ),

                                            const SizedBox(
                                              height: 20,
                                            ),

                                            ritualCard(
                                              'hajj',
                                              openHajj,
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
