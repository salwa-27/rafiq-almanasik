import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../services/app_language.dart';
import '../services/tts_service.dart';
import '../theme/app_style.dart';
import '../widgets/accessibility_controls.dart';

import 'umrah_step_page.dart';

class UmrahMapPage extends StatelessWidget {
  const UmrahMapPage({super.key});

  // ==============================
  // اللغات الثلاث
  // ==============================

  static const Map<String, Map<String, String>> texts = {
    'ar': {
      'title': 'خريطة العمرة',
      'ritual': 'العمرة',
      'mapTitle': 'خطوات العمرة',
      'summary':
      'تعرفي على مراحل أداء العمرة بالترتيب، واضغطي على كل خطوة لعرض تفاصيلها.',
      'instruction':
      'اضغطي على اسم الخطوة داخل الخريطة لفتح تفاصيلها',
      'ihram': 'الإحرام',
      'tawaf': 'الطواف',
      'sai': 'السعي بين الصفا والمروة',
      'haircut': 'الحلق أو التقصير',
      'back': 'رجوع',
      'listen': 'استمع',
    },
    'en': {
      'title': 'Umrah Ritual Map',
      'ritual': 'Umrah',
      'mapTitle': 'Umrah Steps',
      'summary':
      'Follow the Umrah rituals in order and tap each step for details.',
      'instruction':
      'Tap a step name on the map to view its details',
      'ihram': 'Ihram',
      'tawaf': 'Tawaf',
      'sai': "Sa'i between Safa and Marwah",
      'haircut': 'Shaving or Trimming',
      'back': 'Back',
      'listen': 'Listen',
    },
    'ur': {
      'title': 'عمرہ کے مناسک کا نقشہ',
      'ritual': 'عمرہ',
      'mapTitle': 'عمرہ کے مراحل',
      'summary':
      'عمرہ کے مراحل ترتیب سے دیکھیں اور تفصیلات کے لیے کسی مرحلے پر دبائیں۔',
      'instruction':
      'تفصیلات دیکھنے کے لیے نقشے پر مرحلے کے نام کو دبائیں',
      'ihram': 'احرام',
      'tawaf': 'طواف',
      'sai': 'صفا اور مروہ کے درمیان سعی',
      'haircut': 'حلق یا تقصیر',
      'back': 'واپس',
      'listen': 'سنیں',
    },
  };

  // ==============================
  // زر السماعة
  // ==============================

  Widget _audio(
      String text,
      String lang, {
        double size = 32,
      }) {
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: Colors.white,
        shape: const CircleBorder(
          side: BorderSide(
            color: AppStyle.gold,
            width: 1.5,
          ),
        ),
        child: IconButton(
          padding: EdgeInsets.zero,
          tooltip: texts[lang]!['listen'],
          icon: Icon(
            Icons.volume_up_rounded,
            color: AppStyle.green,
            size: size * .55,
          ),
          onPressed: () {
            TtsService.speak(
              text,
              language: lang,
            );
          },
        ),
      ),
    );
  }

  // ==============================
  // عنوان المستطيل الذهبي
  // ==============================

  Widget _mapTitle(
      double width,
      double height,
      Map<String, String> words,
      String lang,
      ) {
    return Positioned(
      left: width * .30,
      top: height * .045,
      width: width * .40,
      height: height * .115,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                words['mapTitle']!,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppStyle.green,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          _audio(
            words['mapTitle']!,
            lang,
            size: 32,
          ),
        ],
      ),
    );
  }

  // ==============================
  // زر خطوة على الخريطة
  // ==============================

  Widget _step(
      BuildContext context, {
        required String keyName,
        required int number,
        required double x,
        required double y,
        required double width,
        required double height,
        required Map<String, String> words,
        required String lang,
      }) {
    return Positioned(
      left: width * x,
      top: height * y,
      child: FractionalTranslation(
        translation: const Offset(-.5, -.5),
        child: Container(
          width: 190,
          constraints: const BoxConstraints(
            minHeight: 42,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .97),
            border: Border.all(
              color: AppStyle.gold,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .12),
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              children: [
                Expanded(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius:
                      BorderRadius.circular(28),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                UmrahStepPage(
                                  stepKey: keyName,
                                ),
                          ),
                        );
                      },
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 6,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor:
                              AppStyle.green,
                              child: Text(
                                '$number',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                words[keyName]!,
                                textAlign:
                                TextAlign.center,
                                style: const TextStyle(
                                  color: AppStyle.green,
                                  fontSize: 12,
                                  fontWeight:
                                  FontWeight.bold,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                  const EdgeInsets.only(left: 5),
                  child: _audio(
                    words[keyName]!,
                    lang,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==============================
  // الخريطة التفاعلية
  // بدون فرض ارتفاع أو تغيير أبعاد الصورة
  // ==============================

  Widget _buildMap(
      BuildContext context,
      Map<String, String> words,
      String lang,
      ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth =
            constraints.maxWidth;

        // مثل الموقع:
        // الكمبيوتر بعرض الصفحة
        // والجوال بخريطة عريضة قابلة للتمرير
        final double mapWidth =
        availableWidth <= 750
            ? 1100
            : math.min(
          availableWidth,
          1360,
        );

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: mapWidth,
              child: Stack(
                children: [
                  // الصورة تحدد ارتفاع الخريطة
                  // تلقائيًا حسب أبعادها الأصلية
                  Image.asset(
                    'assets/images/umrah-map-clean .png',
                    width: mapWidth,
                    fit: BoxFit.fitWidth,
                  ),

                  // عناصر الخريطة
                  Positioned.fill(
                    child: LayoutBuilder(
                      builder: (context, mapSize) {
                        final width =
                            mapSize.maxWidth;
                        final height =
                            mapSize.maxHeight;

                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // عنوان المستطيل الذهبي
                            _mapTitle(
                              width,
                              height,
                              words,
                              lang,
                            ),

                            // 1 الإحرام
                            _step(
                              context,
                              keyName: 'ihram',
                              number: 1,
                              x: .85,
                              y: .22,
                              width: width,
                              height: height,
                              words: words,
                              lang: lang,
                            ),

                            // 2 الطواف
                            _step(
                              context,
                              keyName: 'tawaf',
                              number: 2,
                              x: .18,
                              y: .34,
                              width: width,
                              height: height,
                              words: words,
                              lang: lang,
                            ),

                            // 3 السعي
                            _step(
                              context,
                              keyName: 'sai',
                              number: 3,
                              x: .61,
                              y: .48,
                              width: width,
                              height: height,
                              words: words,
                              lang: lang,
                            ),

                            // 4 الحلق أو التقصير
                            _step(
                              context,
                              keyName: 'haircut',
                              number: 4,
                              x: .30,
                              y: .70,
                              width: width,
                              height: height,
                              words: words,
                              lang: lang,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ==============================
  // الصفحة الرئيسية
  // ==============================

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable:
      AppLanguage.languageNotifier,
      builder: (context, language, _) {
        final lang =
        texts.containsKey(language)
            ? language
            : 'ar';

        final words = texts[lang]!;
        final isRtl = lang != 'en';

        return Directionality(
          textDirection: isRtl
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            backgroundColor:
            const Color(0xFFF6EFDF),

            // الشريط العلوي
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: AppStyle.green,
              foregroundColor: Colors.white,
              centerTitle: true,
              elevation: 0,
              toolbarHeight: 64,
              title: Row(
                children: [
                  IconButton(
                    tooltip: words['back'],
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(isRtl ? Icons.arrow_forward : Icons.arrow_back),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: AccessibilityControls(),
                      ),
                    ),
                  ),
                ],
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: Text(
                    words['title']!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 21,
                    ),
                  ),
                ),
              ),
            ),

            // تمرير الصفحة بالكامل رأسيًا
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // كلمة العمرة
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        16, 16, 16, 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.home_outlined,
                            color: AppStyle.gold,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            words['ritual']!,
                            style: const TextStyle(
                              color: AppStyle.green,
                              fontSize: 25,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 10),
                          _audio(
                            words['ritual']!,
                            lang,
                          ),
                        ],
                      ),
                    ),

                    // الوصف
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      child: Align(
                        alignment:
                        AlignmentDirectional.centerStart,
                        child: Text(
                          words['summary']!,
                          style: const TextStyle(
                            color: AppStyle.green,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ),
                    ),

                    // التعليمات
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              words['instruction']!,
                              style: const TextStyle(
                                color: AppStyle.green,
                                fontSize: 14,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _audio(
                            words['instruction']!,
                            lang,
                          ),
                        ],
                      ),
                    ),

                    // الخريطة بأبعاد الصورة الأصلية
                    _buildMap(
                      context,
                      words,
                      lang,
                    ),

                    // زر الرجوع أسفل الخريطة
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 22,
                        horizontal: 16,
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style:
                            OutlinedButton.styleFrom(
                              backgroundColor:
                              const Color(0xFFF3DCA4),
                              foregroundColor:
                              AppStyle.green,
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 35,
                                vertical: 12,
                              ),
                              side: const BorderSide(
                                color: AppStyle.gold,
                                width: 2,
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              words['back']!,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          _audio(
                            words['back']!,
                            lang,
                            size: 40,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

