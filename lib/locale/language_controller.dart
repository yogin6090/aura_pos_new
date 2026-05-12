import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  final _locale = const Locale('en').obs;
  Locale get locale => _locale.value;

  void changeLanguage(String languageCode) {
    _locale.value = Locale(languageCode);
    Get.updateLocale(_locale.value);
  }
}
