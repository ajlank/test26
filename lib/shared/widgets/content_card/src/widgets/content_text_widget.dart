import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import '../models/content_card_theme.dart';
import 'smart_animated_highlight_text.dart';

class ContentTextWidget extends StatelessWidget {
  const ContentTextWidget({
    super.key,
    required this.content,
    required this.theme,
    this.textStyle,
    this.searchQuery,
  });

  final String content;
  final ContentCardTheme theme;
  final TextStyle? textStyle;
  final String? searchQuery;

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).extension<AppThemeColor>()!;
    final effectiveStyle = textStyle ?? theme.contentStyle;
    if (searchQuery != null && searchQuery!.isNotEmpty) {
      return SmartAnimatedHighlightText(
        text: content,
        searchQuery: searchQuery!,
        style: effectiveStyle,
        highlightStyle: effectiveStyle.copyWith(
          fontWeight: FontWeight.bold,
          color: themeColor.buttonTextColor,
          fontSize: 14,
          backgroundColor: themeColor.primaryColor50.withAlpha(128),
        ),
      );
    }
    return SelectableText(
      content,
      style: effectiveStyle,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    );
  }
}
