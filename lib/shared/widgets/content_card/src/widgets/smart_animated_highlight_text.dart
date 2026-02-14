import 'package:flutter/material.dart';

class SmartAnimatedHighlightText extends StatelessWidget {
  final String text;
  final String searchQuery;
  final TextStyle style;
  final TextStyle highlightStyle;

  const SmartAnimatedHighlightText({
    super.key,
    required this.text,
    required this.searchQuery,
    required this.style,
    required this.highlightStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (searchQuery.isEmpty) {
      return SelectableText(
        text,
        style: style,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.left,
      );
    }

    final List<TextSpan> spans = [];
    final String lowerText = text.toLowerCase();
    final String lowerQuery = searchQuery.toLowerCase();

    int currentIndex = 0;
    int matchIndex = lowerText.indexOf(lowerQuery);

    while (matchIndex != -1) {
      if (matchIndex > currentIndex) {
        spans.add(
          TextSpan(
            text: text.substring(currentIndex, matchIndex),
            style: style,
          ),
        );
      }

      spans.add(
        TextSpan(
          text: text.substring(matchIndex, matchIndex + searchQuery.length),
          style: highlightStyle,
        ),
      );

      currentIndex = matchIndex + searchQuery.length;
      matchIndex = lowerText.indexOf(lowerQuery, currentIndex);
    }

    if (currentIndex < text.length) {
      spans.add(TextSpan(text: text.substring(currentIndex), style: style));
    }

    return SelectableText.rich(
      TextSpan(children: spans, style: style),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    );
  }
}
