import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A section title widget with an optional note.
///
/// Used in the Quran search top sheet to display section headers
/// like "Search In", "Choose Translation", "Search By", etc.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, this.note});

  /// The main title text to display.
  final String title;

  /// Optional note text displayed after the title in a lighter style.
  final String? note;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Row(
      children: [
        Text(
          title,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: themeColor.titleColor,
          ),
        ),
        if (note != null)
          Text(
            ' $note',
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: themeColor.textSecondaryColor,
            ),
          ),
      ],
    );
  }
}
