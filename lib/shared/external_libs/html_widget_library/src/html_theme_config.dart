import 'package:flutter/material.dart';
import 'package:one_ummah/core/theme/font_family.dart';

class HtmlThemeConfig {
  final double baseFontSize;
  final double lineHeight;
  final String fontFamily;
  final Color textColor;
  final Color headingColor;
  final Color backgroundColor;
  final EdgeInsets padding;
  final double arabicFontSize;
  final double arabicSmallFontSize;
  final String arabicFontFamily;

  final Color arabicTextColor;
  final Color arabicBackgroundColor;
  final double titleFontSize;
  final FontWeight titleFontWeight;
  final Color titleColor;

  const HtmlThemeConfig({
    this.baseFontSize = 16.0,
    this.lineHeight = 1.6,
    this.fontFamily = FontFamily.inter,
    this.textColor = const Color(0xFF212121),
    this.headingColor = Colors.black,
    this.backgroundColor = Colors.transparent,
    this.padding = EdgeInsets.zero,
    this.arabicFontSize = 25.0,
    this.arabicSmallFontSize = 22.0,
    this.arabicFontFamily = FontFamily.meQuran,
    this.arabicTextColor = Colors.black87,
    this.arabicBackgroundColor = const Color(0xFFF1F8E9),
    this.titleFontSize = 16.0,
    this.titleFontWeight = FontWeight.normal,
    this.titleColor = Colors.black,
  });

  static const HtmlThemeConfig defaultTheme = HtmlThemeConfig();

  static const HtmlThemeConfig cardTheme = HtmlThemeConfig(
    baseFontSize: 14.0,
    padding: EdgeInsets.all(16.0),
  );

  static const HtmlThemeConfig detailsTheme = HtmlThemeConfig(
    lineHeight: 1.7,
    padding: EdgeInsets.all(20.0),
  );

  static const HtmlThemeConfig educationalTheme = HtmlThemeConfig(
    lineHeight: 1.8,
    padding: EdgeInsets.all(16.0),
  );

  HtmlThemeConfig copyWith({
    double? baseFontSize,
    double? lineHeight,
    String? fontFamily,
    Color? textColor,
    Color? headingColor,
    Color? backgroundColor,
    EdgeInsets? padding,
    double? arabicFontSize,
    double? arabicSmallFontSize,
    String? arabicFontFamily,
    EdgeInsets? arabicPadding,
    Color? arabicTextColor,
    Color? arabicBackgroundColor,
    double? titleFontSize,
    FontWeight? titleFontWeight,
    Color? titleColor,
  }) {
    return HtmlThemeConfig(
      baseFontSize: baseFontSize ?? this.baseFontSize,
      lineHeight: lineHeight ?? this.lineHeight,
      fontFamily: fontFamily ?? this.fontFamily,
      textColor: textColor ?? this.textColor,
      headingColor: headingColor ?? this.headingColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      padding: padding ?? this.padding,
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
      arabicSmallFontSize: arabicSmallFontSize ?? this.arabicSmallFontSize,
      arabicFontFamily: arabicFontFamily ?? this.arabicFontFamily,
      arabicTextColor: arabicTextColor ?? this.arabicTextColor,
      arabicBackgroundColor:
          arabicBackgroundColor ?? this.arabicBackgroundColor,
      titleFontSize: titleFontSize ?? this.titleFontSize,
      titleFontWeight: titleFontWeight ?? this.titleFontWeight,
      titleColor: titleColor ?? this.titleColor,
    );
  }
}
