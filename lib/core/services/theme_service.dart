import 'package:flutter/material.dart';
import 'package:one_ummah/core/theme/app_themes.dart';

class ThemeService {
  ThemeService() {
    _themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);
  }

  late final ValueNotifier<ThemeMode> _themeMode;
  ValueNotifier<ThemeMode> get themeMode => _themeMode;

  bool get isDarkMode => _themeMode.value == ThemeMode.dark;
  bool get isLightMode => _themeMode.value == ThemeMode.light;
  bool get isSystemMode => _themeMode.value == ThemeMode.system;

  void updateTheme(ThemeMode mode) {
    if (_themeMode.value != mode) {
      _themeMode.value = mode;
    }
  }

  void toggleTheme() {
    if (isDarkMode) {
      updateTheme(ThemeMode.light);
    } else {
      updateTheme(ThemeMode.dark);
    }
  }

  ThemeData get lightTheme => AppTheme.lightTheme;
  ThemeData get darkTheme => AppTheme.darkTheme;

  void dispose() {
    _themeMode.dispose();
  }
}
