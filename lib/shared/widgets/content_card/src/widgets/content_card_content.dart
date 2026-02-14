import 'package:flutter/material.dart';
import '../models/content_card_theme.dart';
import 'content_text_widget.dart';

class ContentCardContent extends StatelessWidget {
  final String content;

  final ContentCardTheme theme;

  final TextStyle? textStyle;

  final String? searchQuery;

  const ContentCardContent({
    super.key,
    required this.content,
    required this.theme,
    this.textStyle,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.contentPadding,
      child: Align(
        alignment: Alignment.centerLeft,
        child: ContentTextWidget(
          content: content,
          theme: theme,
          textStyle: textStyle,
          searchQuery: searchQuery,
        ),
      ),
    );
  }
}
