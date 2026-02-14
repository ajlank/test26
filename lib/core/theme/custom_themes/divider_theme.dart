import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';

class CustomDividerTheme {
  CustomDividerTheme._();

  static const DividerThemeData dividerThemeLight = DividerThemeData(
    color: AppColor.primaryColorLight30,
    thickness: 0.5,
  );

  static const DividerThemeData dividerThemeDark = DividerThemeData(
    color: AppColor.primaryColorDark30,
    thickness: 0.5,
  );
}
