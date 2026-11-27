
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart'
    hide TextDirection;

import 'services/app_language.dart';
import 'services/font_size_service.dart';
import 'services/tts_service.dart';
import 'theme/app_style.dart';
import 'pages/splash_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة نظام الترجمة
  await EasyLocalization.ensureInitialized();

  // تحميل اللغة المحفوظة
  await AppLanguage.loadLanguage();

  // تحميل حجم الخط المحفوظ
  await FontSizeService.init();

  // تحميل سرعة الصوت المحفوظة
  await TtsService.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
        Locale('ur'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: Locale(AppLanguage.currentLanguage),
      child: const RafiqAlManasikApp(),
    ),
  );
}

class RafiqAlManasikApp extends StatelessWidget {
  const RafiqAlManasikApp({super.key});

  @override
  Widget build(BuildContext context) {
    final String currentLanguage =
        context.locale.languageCode;

    final bool isRtl =
        currentLanguage == 'ar' ||
        currentLanguage == 'ur';

    return MaterialApp(
      title: 'رفيق المناسك',

      debugShowCheckedModeBanner: false,

      // إعدادات اللغات الثلاث
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates:
          context.localizationDelegates,

      // الألوان والتصميم الأساسي
      theme: ThemeData(
        primaryColor: AppStyle.green,
        scaffoldBackgroundColor: AppStyle.cream,
        useMaterial3: true,
      ),

      // اتجاه الواجهة وتكبير الخط
      builder: (context, child) {
        return ValueListenableBuilder<int>(
          valueListenable: FontSizeService.sizeNotifier,
          builder: (context, fontSize, _) {
            final mediaQuery = MediaQuery.of(context);

            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(
                  1.0 + (fontSize / 100),
                ),
              ),
              child: Directionality(
                textDirection: isRtl
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: child ?? const SizedBox(),
              ),
            );
          },
        );
      },

      // أول صفحة عند تشغيل التطبيق
      home: const SplashPage(),
    );
  }
}
