import 'package:flutter/material.dart';

class ScheduleCardTheme {
  final Color backgroundColor;
  final Color iconBackgroundColor;
  final Color iconColor;
  final Color titleColor;
  final Color subtitleColor;
  final Color moreIconColor;
  final Color? borderColor;
  final double? borderWidth;
  final double borderRadius;
  final EdgeInsets padding;
  final double iconSize;
  final double iconTextGap;
  final double headerBottomGap;
  final double detailsGap;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;

  const ScheduleCardTheme({
    this.backgroundColor = const Color(0xFFFBFFFB),
    this.iconBackgroundColor = const Color(0xFFDCE9E2),
    this.iconColor = const Color(0xFF6B8A7A),
    this.titleColor = const Color(0xFF1F2937),
    this.subtitleColor = const Color(0xFF6B7280),
    this.moreIconColor = const Color(0xFF6B7280),
    this.borderColor,
    this.borderWidth = 1.0,
    this.borderRadius = 16.0,
    this.padding = const EdgeInsets.only(left: 18.0, top: 18.0, bottom: 18.0),
    this.iconSize = 40.0,
    this.iconTextGap = 16.0,
    this.headerBottomGap = 16.0,
    this.detailsGap = 4.0,
    this.titleStyle = const TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
    this.subtitleStyle = const TextStyle(fontSize: 14),
  });

  ScheduleCardTheme copyWith({
    Color? backgroundColor,
    Color? iconBackgroundColor,
    Color? iconColor,
    Color? titleColor,
    Color? subtitleColor,
    Color? moreIconColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    EdgeInsets? padding,
    double? iconSize,
    double? iconTextGap,
    double? headerBottomGap,
    double? detailsGap,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
  }) {
    return ScheduleCardTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      iconBackgroundColor: iconBackgroundColor ?? this.iconBackgroundColor,
      iconColor: iconColor ?? this.iconColor,
      titleColor: titleColor ?? this.titleColor,
      subtitleColor: subtitleColor ?? this.subtitleColor,
      moreIconColor: moreIconColor ?? this.moreIconColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      iconSize: iconSize ?? this.iconSize,
      iconTextGap: iconTextGap ?? this.iconTextGap,
      headerBottomGap: headerBottomGap ?? this.headerBottomGap,
      detailsGap: detailsGap ?? this.detailsGap,
      titleStyle: titleStyle ?? this.titleStyle,
      subtitleStyle: subtitleStyle ?? this.subtitleStyle,
    );
  }
}
