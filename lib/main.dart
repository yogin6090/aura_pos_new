import 'package:aura_pos/locale/app_localizations.dart';
import 'package:aura_pos/locale/language_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/address_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/feedback_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/dashboard_screen.dart';
import 'package:aura_pos/screens/splash_screen.dart';
import 'package:aura_pos/utils/app_theme.dart';
import 'package:aura_pos/utils/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

void main() {
  // Initialize Controllers
  Get.put(ThemeController());
  Get.put(LanguageController());
  Get.put(ProfileController());
  Get.lazyPut(() => AddressController());
  Get.lazyPut(() => FeedbackController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final languageController = Get.find<LanguageController>();

    return Obx(
      () => GetMaterialApp(
        title: 'Aura POS',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.themeMode,
        locale: languageController.locale,
        supportedLocales: const [
          Locale('en', ''),
          Locale('hi', ''),
        ],
        localizationsDelegates: const [
          AppLocalizations(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback: (locale, supportedLocales) => locale,
        home: const DashboardScreen(),
      ),
    );
  }
}
