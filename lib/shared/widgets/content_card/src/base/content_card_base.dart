import 'package:flutter/material.dart';
import 'package:one_ummah/shared/widgets/content_card/src/models/content_card_theme.dart';

/// Base class for all content card widgets
/// Provides common functionality and theming
abstract class ContentCardBase extends StatelessWidget {
  final ContentCardTheme? theme;

  const ContentCardBase({super.key, this.theme});

  /// Get the effective theme by merging with defaults
  ContentCardTheme getEffectiveTheme() {
    return theme ?? const ContentCardTheme();
  }

  /// Helper method to calculate spacing based on section type
  double getSpacing(ContentCardTheme theme, String section) {
    switch (section) {
      case 'narrator':
      case 'transliteration':
      case 'translation':
      case 'note':
        return theme.contentSectionSpacing;
      case 'footer':
        return theme.footerSpacing;
      case 'reference':
        return theme.referenceSpacing;
      case 'actions':
        return theme.actionsSpacing;
      case 'arabicBefore':
      case 'arabicAfter':
        return theme.arabicTextSpacing;
      default:
        return theme.sectionSpacing;
    }
  }

  /// Get calculated background color with fallback
  Color getBackgroundColor(
    BuildContext context,
    ContentCardTheme effectiveTheme,
  ) {
    final themeData = Theme.of(context);
    return effectiveTheme.cardDecoration != null
        ? Colors.transparent
        : (effectiveTheme.backgroundColor == Colors.transparent
              ? themeData.colorScheme.surface
              : effectiveTheme.backgroundColor ??
                    themeData.colorScheme.surface);
  }

  /// Get card decoration with fallback
  BoxDecoration getCardDecoration(
    BuildContext context,
    ContentCardTheme effectiveTheme,
  ) {
    return effectiveTheme.cardDecoration ??
        BoxDecoration(
          color: getBackgroundColor(context, effectiveTheme),
          borderRadius: effectiveTheme.borderRadius,
        );
  }
}
