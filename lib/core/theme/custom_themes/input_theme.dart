import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class InputTheme {
  InputTheme._();

  static InputDecorationTheme inputThemeLight = InputDecorationTheme(
    fillColor: AppColor.shadeColorLight,
    filled: true,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorLight30),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorLight30),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorLight100),
    ),
  );

  static InputDecorationTheme inputThemeDark = InputDecorationTheme(
    fillColor: AppColor.shadeColorDark,
    filled: true,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorDark30),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorDark30),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.primaryColorDark100),
    ),
  );
}
