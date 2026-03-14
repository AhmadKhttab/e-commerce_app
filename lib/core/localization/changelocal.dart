// ignore_for_file: camel_case_types

import 'package:e_commerce_app/core/constant/theme.dart';
import 'package:e_commerce_app/core/function/fcmconfig.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class localController extends GetxController {
  Locale? language;
  MyServices myServices = Get.find();
  ThemeData? appTheme;
  changeLang(String langcode) {
    Locale locale = Locale(langcode);
    myServices.sharedPref.setString('lang', langcode);
    appTheme = langcode == 'ar' ? arabicTheme : englishTheme;
    Get.changeTheme(appTheme!);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    requestPermissionNotification();
    fcmconfig();
    String? savedLang = myServices.sharedPref.getString('lang');
    String langCode = savedLang ?? Get.deviceLocale!.languageCode;

    language = Locale(langCode);
    appTheme = langCode == 'ar' ? arabicTheme : englishTheme;

    super.onInit();
  }
}
