import 'package:flutter/material.dart';

class TajweedMarkupHelper {
  static TextSpan processMarkup({
    required String text,
    required Map<String, String> colorMap,
  }) {
    final List<InlineSpan> spans = [];
    final RegExp exp = RegExp(r'\[(.*?)\]\((.*?)\)');
    final Iterable<RegExpMatch> matches = exp.allMatches(text);

    int lastIndex = 0;

    for (final match in matches) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }

      final String content = match.group(1)!;
      final String ruleId = match.group(2)!;
      final String? colorHex = colorMap[ruleId];
      final Color? color = colorHex != null ? _hexToColor(colorHex) : null;

      spans.add(
        TextSpan(
          text: content,
          style: color != null ? TextStyle(color: color) : null,
        ),
      );

      lastIndex = match.end;
    }

    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex)));
    }

    return TextSpan(children: spans);
  }
}

Color _hexToColor(String hexColor) {
  final String hex = hexColor.replaceFirst('#', '');
  return Color(int.parse('FF$hex', radix: 16));
}
