import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  var themeMode = ThemeMode.system.obs;

  ThemeMode get appThemeMode => themeMode.value;

  void setTheme(ThemeMode mode) {
    themeMode.value = mode;
    update();
  }

  void toggleTheme() {
    switch (themeMode.value) {
      case ThemeMode.system:
        themeMode.value = ThemeMode.light;
        break;
      case ThemeMode.light:
        themeMode.value = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        themeMode.value = ThemeMode.system;
        break;
    }
    update();
  }

  IconData get themeIcon {
    switch (themeMode.value) {
      case ThemeMode.light:
        return Icons.wb_sunny;
      case ThemeMode.dark:
        return Icons.nights_stay;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }
}
