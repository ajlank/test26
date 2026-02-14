import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import '../models/content_card_theme.dart';

/// Footer widget for ContentCard
/// Displays footer text with a divider line above it
/// Used for additional information or disclaimers
class ContentCardFooter extends StatelessWidget {
  final String footerText;

  final ContentCardTheme theme;

  const ContentCardFooter({
    super.key,
    required this.footerText,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Divider
        Padding(
          padding: theme.contentPadding,
          child: Divider(
            height: 1,
            thickness: 1,
            color:
                theme.footerDividerColor ??
                themeData.dividerColor.withValues(alpha: 0.3),
          ),
        ),
        const SizedBox(height: 8.0),
        // Footer text
        Padding(
          padding: theme.contentPadding,
          child: Text(
            footerText,
            style: theme.footerStyle.copyWith(
              color:
                  themeData.extension<AppThemeColor>()?.textSecondaryColor ??
                  themeData.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            ),
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }
}
