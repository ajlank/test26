import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A reusable number badge widget commonly used for displaying
/// chapter numbers, section numbers, list indices, etc.
class NumberBadge extends StatelessWidget {
  const NumberBadge({
    super.key,
    required this.number,
    this.size = fortyFourPx,
    this.borderRadius = eightPx,
    this.backgroundColor,
    this.textColor,
    this.fontSize = fourteenPx,
    this.fontWeight = FontWeight.w600,
  });

  /// The number to display
  final int number;

  /// Size of the badge (width and height)
  final double size;

  /// Border radius of the badge
  final double borderRadius;

  /// Background color (defaults to primaryColor10)
  final Color? backgroundColor;

  /// Text color (defaults to primaryColor)
  final Color? textColor;

  /// Font size of the number
  final double fontSize;

  /// Font weight of the number
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? themeColor.primaryColor10,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.center,
      child: Text(
        number.toString(),
        style: textTheme.bodyMedium?.copyWith(
          color: textColor ?? themeColor.primaryColor,
          fontWeight: fontWeight,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
