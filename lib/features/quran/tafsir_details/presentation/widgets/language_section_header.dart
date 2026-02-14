import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Header widget for language sections
/// Displays language name and source count (no expansion functionality)
/// Follows Quran-Majeed's minimal design
class LanguageSectionHeader extends StatelessWidget {
  const LanguageSectionHeader({
    super.key,
    required this.languageName,
    required this.sourceCount,
  });

  final String languageName;
  final int sourceCount;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: twelvePx,
      ),
      decoration: BoxDecoration(
        color: themeColor.primaryColor.withValues(alpha: 0.08),
      ),
      child: Row(
        children: [
          // Language name
          Expanded(
            child: Text(
              languageName,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
          ),

          // Source count
          Text(
            '($sourceCount)',
            style: textTheme.bodySmall?.copyWith(
              color: themeColor.textSecondaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
