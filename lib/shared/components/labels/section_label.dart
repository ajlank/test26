import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A reusable section label widget that displays styled text.
///
/// This widget provides consistent styling for section headers across
/// different features like daily dua and daily hadith.
class SectionLabel extends StatelessWidget {
  const SectionLabel({
    super.key,
    required this.label,
    this.fontSize,
    this.color,
    this.fontWeight,
  });

  /// The text to display as the label.
  final String label;

  /// Optional custom font size. Defaults to the theme's labelLarge size.
  final double? fontSize;

  /// Optional custom color. Defaults to the primary color from theme.
  final Color? color;

  /// Optional custom font weight. Defaults to FontWeight.w600.
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontSize: fontSize,
        color: color ?? context.colors.primaryColor,
        fontWeight: fontWeight ?? FontWeight.w600,
      ),
    );
  }
}
