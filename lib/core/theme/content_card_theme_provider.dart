import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Centralized theme provider for content cards (Dua, Ruqyah, etc.)
/// Implements caching to avoid rebuilding themes on every render
///
/// Usage:
/// ```dart
/// final theme = ContentCardThemeProvider.getContentCardTheme(context);
/// ```
class ContentCardThemeProvider {
  ContentCardThemeProvider._(); // Private constructor

  // Theme cache
  static final Map<String, ContentCardTheme> _contentCardThemeCache = {};

  /// Gets cached ContentCard theme for details view
  /// Caches based on dark mode, font sizes, and Arabic font family
  static ContentCardTheme getContentCardDetailsTheme(
    BuildContext context, {
    double? arabicFontSize,
    double? translationFontSize,
    String? arabicFontFamily,
  }) {
    final colors = context.colors;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    final arabicSize = arabicFontSize ?? 22.0;
    final translationSize = translationFontSize ?? 16.0;

    // Create cache key including font family
    final cacheKey =
        '$isDark-$arabicSize-$translationSize-${arabicFontFamily ?? 'default'}';

    // Return cached if exists
    if (_contentCardThemeCache.containsKey(cacheKey)) {
      return _contentCardThemeCache[cacheKey]!;
    }

    // Build and cache new theme
    final newTheme = ContentCardTheme(
      cardPadding: const EdgeInsets.symmetric(vertical: twelvePx),
      contentPadding: paddingH12,
      headerPadding: paddingH12,
      borderRadius: radius16,
      cardDecoration: BoxDecoration(
        color: colors.cardBgColor,
        borderRadius: radius16,
      ),
      sectionSpacing: twentyPx,
      contentSectionSpacing: sixteenPx,
      arabicTextSpacing: twentyPx,
      referenceSpacing: twentyPx,
      actionsSpacing: twentyFourPx,
      avatarRadius: eighteenPx, // 36px diameter
      avatarBackgroundColor: colors.primaryColor,
      avatarTextColor: Colors.white,
      avatarTextStyle:
          textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontSize: fourteenPx, // Match sub-category (size * 0.45 ≈ 14px)
            fontWeight: FontWeight.w600,
          ) ??
          const TextStyle(
            color: Colors.white,
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
      headerTitleStyle:
          textTheme.titleMedium?.copyWith(
            fontSize: fourteenPx,
            fontWeight: FontWeight.w600,
            color: colors.primaryColor,
          ) ??
          const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.blue,
          ),
      contentStyle:
          textTheme.bodyMedium?.copyWith(
            fontSize: translationSize,
            color: colors.textPrimaryColor,
            height: 1.6,
          ) ??
          TextStyle(fontSize: translationSize, height: 1.6),
      arabicTextStyle:
          textTheme.displaySmall?.copyWith(
            fontSize: arabicSize,
            height: 1.8,
            color: colors.titleColor,
            fontFamily: arabicFontFamily,
          ) ??
          TextStyle(
            fontSize: arabicSize,
            height: 1.8,
            fontFamily: arabicFontFamily,
          ),
      transliterationStyle:
          textTheme.bodyMedium?.copyWith(
            fontSize: translationSize,
            fontStyle: FontStyle.italic,
            color: colors.textSecondaryColor,
            height: 1.6,
          ) ??
          TextStyle(fontSize: translationSize, fontStyle: FontStyle.italic, height: 1.6),
      translationStyle:
          textTheme.bodyMedium?.copyWith(
            fontSize: translationSize,
            color: colors.textPrimaryColor,
            height: 1.6,
          ) ??
          TextStyle(fontSize: translationSize, height: 1.6),
      noteStyle:
          textTheme.bodyMedium?.copyWith(
            fontSize: translationSize,
            color: colors.textPrimaryColor,
            height: 1.6,
          ) ??
          TextStyle(fontSize: translationSize, height: 1.6),
      footerStyle:
          textTheme.bodyMedium?.copyWith(
            fontSize: translationSize,
            color: colors.textSecondaryColor,
            height: 1.6,
          ) ??
          TextStyle(fontSize: translationSize, height: 1.6),
      footerSpacing: sixteenPx,
      footerDividerColor: isDark
          ? colors.textSecondaryColor.withValues(alpha: 0.2)
          : colors.textSecondaryColor.withValues(alpha: 0.15),
      referenceLabelStyle:
          textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.primaryColor,
            fontSize: fourteenPx,
          ) ??
          const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      referenceTextStyle:
          textTheme.bodyMedium?.copyWith(
            color: colors.subTitleColor,
            fontSize: fourteenPx,
            height: 1.5,
          ) ??
          const TextStyle(fontSize: 14, height: 1.5),
      actionIconColor: colors.primaryColor,
      actionIconSize: twentyTwoPx,
      actionsPadding: paddingH12,
      actionsButtonSpacing: sixteenPx,
      referenceTextSpacing: fourPx,
      checkContainerColor: colors.primaryColor10,
      checkIconColor: colors.primaryColor,
    );

    // Cache and return
    _contentCardThemeCache[cacheKey] = newTheme;
    return newTheme;
  }

  /// Clear all theme caches
  /// Call this when theme or font settings change globally
  static void clearCache() {
    _contentCardThemeCache.clear();
  }

  /// Clear specific theme cache
  static void clearThemeCache(String cacheKey) {
    _contentCardThemeCache.remove(cacheKey);
  }
}
