import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class CustomCardTheme {
  CustomCardTheme._();

  static const CardThemeData cardThemeLight = CardThemeData(
    color: AppColor.cardBgColorLight,
    elevation: 2,
    shadowColor: AppColor.cardShadowColorLight,
  );

  static const CardThemeData cardThemeDark = CardThemeData(
    color: AppColor.cardBgColorDark,
    elevation: 2,
    shadowColor: AppColor.cardShadowColorDark,
  );
}
