import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/theme/custom_themes/appbar_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/card_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/check_box_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/color_scheme_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/custom_text_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/divider_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/elevated_button_theme.dart';
import 'package:one_ummah/core/theme/custom_themes/input_theme.dart';
import 'package:one_ummah/core/theme/font_family.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => _buildLightTheme();
  static ThemeData get darkTheme => _buildDarkTheme();

  static ThemeData _buildLightTheme() => ThemeData(
    hintColor: AppColor.subTitleColorLight,
    extensions: const [AppThemeColor.light],
    fontFamily: DynamicFonts.primary,
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF4F4F4),
    primaryColor: AppColor.primaryColorLight100,
    brightness: Brightness.light,
    colorScheme: CustomColorScheme.colorSchemeLight,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      },
    ),
    inputDecorationTheme: InputTheme.inputThemeLight,
    appBarTheme: CustomAppbarTheme.appBarThemeLight,
    dividerTheme: CustomDividerTheme.dividerThemeLight,
    textTheme: CustomTextTheme.baseTextTheme.apply(
      bodyColor: AppColor.titleColorLight,
      displayColor: AppColor.titleColorLight,
      fontFamily: DynamicFonts.primary,
    ),
    cardTheme: CustomCardTheme.cardThemeLight,
    elevatedButtonTheme: CustomElevatedButtonTheme.elevatedButtonThemeLight,
    checkboxTheme: CheckBoxTheme.checkBoxThemeLight,
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(AppColor.primaryColorLight100),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    ),
  );

  static ThemeData _buildDarkTheme() => ThemeData(
    hintColor: AppColor.subTitleColorDark,
    extensions: const [AppThemeColor.dark],
    fontFamily: DynamicFonts.primary,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.backgroundColorDark,
    primaryColor: AppColor.primaryColorDark100,
    brightness: Brightness.dark,
    colorScheme: CustomColorScheme.colorSchemeDark,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      },
    ),
    inputDecorationTheme: InputTheme.inputThemeDark,
    appBarTheme: CustomAppbarTheme.appBarThemeDark,
    dividerTheme: CustomDividerTheme.dividerThemeDark,
    textTheme: CustomTextTheme.baseTextTheme.apply(
      bodyColor: AppColor.titleColorDark,
      displayColor: AppColor.titleColorDark,
      fontFamily: DynamicFonts.primary,
    ),
    cardTheme: CustomCardTheme.cardThemeDark,
    elevatedButtonTheme: CustomElevatedButtonTheme.elevatedButtonThemeDark,
    checkboxTheme: CheckBoxTheme.checkBoxThemeDark,
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(AppColor.primaryColorDark100),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    ),
  );
}
