import 'package:flutter/material.dart';

class ExpandableTheme {
  final EdgeInsets containerPadding;
  final EdgeInsets headerPadding;
  final EdgeInsets contentPadding;
  final BorderRadius? borderRadius;
  final Color? expandedBackgroundColor;
  final Color? collapsedBackgroundColor;
  final Color? dividerColor;
  final double dividerHeight;
  final EdgeInsets dividerMargin;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Color? leadingColor;
  final double leadingSize;
  final Color? trailingIconColor;
  final Duration animationDuration;
  final Curve animationCurve;
  final bool enableRipple;
  final double headerHeight;

  const ExpandableTheme({
    this.containerPadding = EdgeInsets.zero,
    this.headerPadding = const EdgeInsets.all(16.0),
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16.0),
    this.borderRadius,
    this.expandedBackgroundColor,
    this.collapsedBackgroundColor,
    this.dividerColor,
    this.dividerHeight = 1.0,
    this.dividerMargin = const EdgeInsets.symmetric(horizontal: 17.0),
    this.titleStyle,
    this.subtitleStyle,
    this.leadingColor,
    this.leadingSize = 24.0,
    this.trailingIconColor,
    this.animationDuration = const Duration(milliseconds: 400),
    this.animationCurve = Curves.fastOutSlowIn,
    this.enableRipple = true,
    this.headerHeight = 48.0,
  });

  ExpandableTheme copyWith({
    EdgeInsets? containerPadding,
    EdgeInsets? headerPadding,
    EdgeInsets? contentPadding,
    BorderRadius? borderRadius,
    Color? expandedBackgroundColor,
    Color? collapsedBackgroundColor,
    Color? dividerColor,
    double? dividerHeight,
    EdgeInsets? dividerMargin,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    Color? leadingColor,
    double? leadingSize,
    Color? trailingIconColor,
    Duration? animationDuration,
    Curve? animationCurve,
    bool? enableRipple,
    double? headerHeight,
  }) {
    return ExpandableTheme(
      containerPadding: containerPadding ?? this.containerPadding,
      headerPadding: headerPadding ?? this.headerPadding,
      contentPadding: contentPadding ?? this.contentPadding,
      borderRadius: borderRadius ?? this.borderRadius,
      expandedBackgroundColor:
          expandedBackgroundColor ?? this.expandedBackgroundColor,
      collapsedBackgroundColor:
          collapsedBackgroundColor ?? this.collapsedBackgroundColor,
      dividerColor: dividerColor ?? this.dividerColor,
      dividerHeight: dividerHeight ?? this.dividerHeight,
      dividerMargin: dividerMargin ?? this.dividerMargin,
      titleStyle: titleStyle ?? this.titleStyle,
      subtitleStyle: subtitleStyle ?? this.subtitleStyle,
      leadingColor: leadingColor ?? this.leadingColor,
      leadingSize: leadingSize ?? this.leadingSize,
      trailingIconColor: trailingIconColor ?? this.trailingIconColor,
      animationDuration: animationDuration ?? this.animationDuration,
      animationCurve: animationCurve ?? this.animationCurve,
      enableRipple: enableRipple ?? this.enableRipple,
      headerHeight: headerHeight ?? this.headerHeight,
    );
  }
}
