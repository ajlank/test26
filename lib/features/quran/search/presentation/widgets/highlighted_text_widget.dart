import 'package:flutter/material.dart';

/// A widget that displays rich text with highlighted search terms.
///
/// This widget renders a [TextSpan] with customizable alignment,
/// max lines, and overflow behavior. It's primarily used to display
/// search results with highlighted matching terms.
class HighlightedTextWidget extends StatelessWidget {
  /// The text span containing the styled text with highlights
  final TextSpan textSpan;

  /// Text alignment for the displayed text
  final TextAlign textAlign;

  /// Maximum number of lines to display. If null, no limit is applied.
  final int? maxLines;

  /// How to handle text overflow
  final TextOverflow overflow;

  const HighlightedTextWidget({
    super.key,
    required this.textSpan,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: textSpan,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
