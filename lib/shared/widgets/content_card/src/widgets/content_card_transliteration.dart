import 'package:flutter/material.dart';
import '../models/content_card_theme.dart';
import 'transliteration_content_widget.dart';

class ContentCardTransliteration extends StatelessWidget {
  final String transliterationText;

  final ContentCardTheme theme;

  final String? searchQuery;

  const ContentCardTransliteration({
    super.key,
    required this.transliterationText,
    required this.theme,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.contentPadding,
      child: Align(
        alignment: Alignment.centerLeft,
        child: TransliterationContentWidget(
          transliterationText: transliterationText,
          theme: theme,
          searchQuery: searchQuery,
        ),
      ),
    );
  }
}
