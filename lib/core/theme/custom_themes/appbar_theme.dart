import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class CustomAppbarTheme {
  CustomAppbarTheme._();

  static AppBarTheme get appBarThemeLight => AppBarTheme(
    backgroundColor: const Color(0xFFF4F4F4),
    elevation: 0,
    scrolledUnderElevation: 0,
    titleTextStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColor.titleColorLight,
    ),
    iconTheme: const IconThemeData(color: AppColor.titleColorLight),
  );

  static AppBarTheme get appBarThemeDark => AppBarTheme(
    backgroundColor: AppColor.backgroundColorDark,
    elevation: 0,
    scrolledUnderElevation: 0,
    titleTextStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColor.titleColorDark,
    ),
    iconTheme: const IconThemeData(color: AppColor.titleColorDark),
  );
}
