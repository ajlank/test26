import 'package:flutter/material.dart';
import '../models/content_card_theme.dart';
import 'translation_content_widget.dart';

class ContentCardTranslation extends StatelessWidget {
  final String translationText;

  final ContentCardTheme theme;

  final String? searchQuery;

  const ContentCardTranslation({
    super.key,
    required this.translationText,
    required this.theme,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.contentPadding,
      child: Align(
        alignment: Alignment.centerLeft,
        child: TranslationContentWidget(
          translationText: translationText,
          theme: theme,
          searchQuery: searchQuery,
        ),
      ),
    );
  }
}
