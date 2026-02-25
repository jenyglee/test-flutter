import 'package:flutter/material.dart';

class CustomThemeMode {
  static final CustomThemeMode instance = CustomThemeMode._internal();
  static ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.system);
  factory CustomThemeMode() => instance;

  static void change() {
    switch (themeMode.value) {
      case ThemeMode.light:
        themeMode.value = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        themeMode.value = ThemeMode.light;
        break;
      default:
    }
  }

  static void changeLight() {
    themeMode.value = ThemeMode.light;
  }

  static void changeDark() {
    themeMode.value = ThemeMode.dark;
  }

  CustomThemeMode._internal();
}
