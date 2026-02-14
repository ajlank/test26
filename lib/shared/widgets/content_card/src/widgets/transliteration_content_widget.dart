import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import '../models/content_card_theme.dart';
import 'smart_animated_highlight_text.dart';

class TransliterationContentWidget extends StatelessWidget {
  const TransliterationContentWidget({
    super.key,
    required this.transliterationText,
    required this.theme,
    this.searchQuery,
  });

  final String transliterationText;
  final ContentCardTheme theme;
  final String? searchQuery;

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<AppThemeColor>()!;
    if (searchQuery != null && searchQuery!.isNotEmpty) {
      return SmartAnimatedHighlightText(
        text: transliterationText,
        searchQuery: searchQuery!,
        style: theme.transliterationStyle,
        highlightStyle: theme.transliterationStyle.copyWith(
          fontWeight: FontWeight.bold,
          color: themeColor.buttonTextColor,
          fontSize: 14,
          backgroundColor: themeColor.primaryColor50.withAlpha(128),
        ),
      );
    }
    return SelectableText(
      transliterationText,
      style: theme.transliterationStyle,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    );
  }
}
