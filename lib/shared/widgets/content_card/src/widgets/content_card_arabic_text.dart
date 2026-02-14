import 'package:flutter/material.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/word_by_word_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/helpers/tajweed_text_cache.dart';
import '../models/content_card_theme.dart';

class ContentCardArabicText extends StatelessWidget {
  final String arabicText;
  final ContentCardTheme theme;
  final List<WordByWordEntity>? wordByWordData;
  final bool showTajweed;

  const ContentCardArabicText({
    super.key,
    required this.arabicText,
    required this.theme,
    this.wordByWordData,
    this.showTajweed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.contentPadding,
      child: RepaintBoundary(child: _buildText()),
    );
  }

  Widget _buildText() {
    if (showTajweed && wordByWordData != null && wordByWordData!.isNotEmpty) {
      return _buildTajweedText();
    }

    return SelectableText(
      arabicText,
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      style: theme.arabicTextStyle,
    );
  }

  Widget _buildTajweedText() {
    final List<InlineSpan> wordSpans = [];

    for (int i = 0; i < wordByWordData!.length; i++) {
      final word = wordByWordData![i];

      if (word.annotationJson != null && word.annotationJson!.isNotEmpty) {
        wordSpans.add(
          TajweedTextCache.getProcessedText(
            annotationJson: word.annotationJson!,
            showTajweed: showTajweed,
          ),
        );
      } else {
        wordSpans.add(TextSpan(text: word.arabicText));
      }

      if (i < wordByWordData!.length - 1) {
        wordSpans.add(const TextSpan(text: ' '));
      }
    }

    return SelectableText.rich(
      TextSpan(children: wordSpans, style: theme.arabicTextStyle),
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
    );
  }
}
