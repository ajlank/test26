import 'package:flutter/material.dart';

class ActionListTileTheme {
  final double iconSize;
  final double iconTextGap;
  final double containerHeight;
  final EdgeInsets padding;
  final TextStyle textStyle;
  final TextStyle? subtitleStyle;
  final Color? iconColor;
  final Color? checkboxColor;
  final Color? radioColor;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final bool enableRipple;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;
  final int maxLines;
  const ActionListTileTheme({
    this.iconSize = 22.0,
    this.iconTextGap = 20.0,
    this.subtitleStyle,
    this.containerHeight = 55.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 20.0),
    this.textStyle = const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
    ),

    this.iconColor,
    this.checkboxColor,
    this.radioColor,
    this.backgroundColor,
    this.borderRadius,
    this.enableRipple = true,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.maxLines = 1,
  });

  ActionListTileTheme copyWith({
    double? iconSize,
    double? iconTextGap,
    double? containerHeight,
    EdgeInsets? padding,
    TextStyle? textStyle,
    TextStyle? subtitleStyle,
    Color? iconColor,
    Color? checkboxColor,
    Color? radioColor,
    Color? backgroundColor,
    BorderRadius? borderRadius,
    bool? enableRipple,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisAlignment? mainAxisAlignment,
    int? maxLines,
  }) {
    return ActionListTileTheme(
      iconSize: iconSize ?? this.iconSize,
      iconTextGap: iconTextGap ?? this.iconTextGap,
      containerHeight: containerHeight ?? this.containerHeight,
      subtitleStyle: subtitleStyle ?? this.subtitleStyle,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
      iconColor: iconColor ?? this.iconColor,
      checkboxColor: checkboxColor ?? this.checkboxColor,
      radioColor: radioColor ?? this.radioColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      enableRipple: enableRipple ?? this.enableRipple,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
      maxLines: maxLines ?? this.maxLines,
    );
  }
}
