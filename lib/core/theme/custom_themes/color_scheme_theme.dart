import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class CustomColorScheme {
  CustomColorScheme._();

  static const ColorScheme colorSchemeLight = ColorScheme.light(
    error: AppColor.errorColor,
    primary: AppColor.primaryColorLight,
    secondary: AppColor.secondaryColorLight,
    surface: Color(0xFFF4F4F4),
  );

  static const ColorScheme colorSchemeDark = ColorScheme.dark(
    error: AppColor.errorColor,
    primary: AppColor.primaryColorDark,
    secondary: AppColor.secondaryColorDark,
    surface: AppColor.backgroundColorDark,
  );
}
