import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import '../models/content_card_theme.dart';
import 'smart_animated_highlight_text.dart';

class TranslationContentWidget extends StatelessWidget {
  const TranslationContentWidget({
    super.key,
    required this.translationText,
    required this.theme,
    this.searchQuery,
  });

  final String translationText;
  final ContentCardTheme theme;
  final String? searchQuery;

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<AppThemeColor>()!;
    if (searchQuery != null && searchQuery!.isNotEmpty) {
      return RepaintBoundary(
        child: SmartAnimatedHighlightText(
          text: translationText,
          searchQuery: searchQuery!,
          style: theme.translationStyle,
          highlightStyle: theme.translationStyle.copyWith(
            fontWeight: FontWeight.bold,
            color: themeColor.buttonTextColor,
            fontSize: 20,
            backgroundColor: themeColor.primaryColor50.withAlpha(128),
          ),
        ),
      );
    }
    return RepaintBoundary(
      child: SelectableText(
        translationText,
        style: theme.translationStyle,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.left,
      ),
    );
  }
}
