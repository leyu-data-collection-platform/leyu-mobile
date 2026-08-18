import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppColors {

  // Primary Colors
  static const Color primary = Color(0xFF095FAF);
  static const Color secondary = Color(0xFF00ADB5);
  static const Color appBgColor = Color(0xFFFBFBFB);
  static const Color inputBgColor = Color(0xFFEBEDF1);


  // Other
  static const Color red = Color(0xFFD60700);
  static const Color green = Color(0xFF02C27D);
  static const Color blue = Color(0xFF3C85F8);
  static const Color yellow = Color(0xFFFF8A00);
  static const Color gray = Color(0xFFF3F3F3);
  static const Color grayText = Color(0xFF8F92A1);
  static const Color darkGray = Color(0xFF4D4D4D);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightBlue = Color(0xFFEAF2FF);
  static const Color lightPink = Color(0xFFFEF7FF);
  static const Color inputBorderColor = Color(0xFF79747E);

  // Theme-aware semantic colors. These read the app's current brightness
  // (set via ThemeController -> GetMaterialApp themeMode) so existing screens
  // opt in by using these instead of the raw constants above, without
  // affecting screens that still use the raw light-mode-only constants.
  static Color get background =>
      Get.isDarkMode ? const Color(0xFF121417) : appBgColor;
  static Color get surface =>
      Get.isDarkMode ? const Color(0xFF1E2126) : Colors.white;
  static Color get inputFill =>
      Get.isDarkMode ? const Color(0xFF262A30) : inputBgColor;
  static Color get textPrimary =>
      Get.isDarkMode ? const Color(0xFFECEDEE) : darkGray;
  static Color get textSecondary =>
      Get.isDarkMode ? const Color(0xFFA0A4AB) : grayText;
  static Color get borderColor =>
      Get.isDarkMode ? const Color(0xFF33373E) : inputBorderColor;
}
