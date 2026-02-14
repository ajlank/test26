import 'package:flutter/material.dart';

/// A widget that highlights matched text ranges within a string.
///
/// This widget is used to display search results with the matching
/// portions of text visually emphasized using the theme's primary color.
///
/// Example:
/// ```dart
/// TextHighlighter(
///   text: 'The Prophet said...',
///   query: 'Prophet',
///   baseStyle: TextStyle(fontSize: 14),
/// )
/// ```
class TextHighlighter extends StatelessWidget {
  const TextHighlighter({
    super.key,
    required this.text,
    this.query,
    this.matchedRanges,
    this.baseStyle,
    this.highlightStyle,
    this.highlightColor,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
    this.textAlign = TextAlign.start,
  });

  /// The full text to display
  final String text;

  /// The search query to highlight (case-insensitive matching)
  /// If provided, this will be used to find and highlight matches.
  /// If [matchedRanges] is also provided, [matchedRanges] takes precedence.
  final String? query;

  /// Pre-computed text ranges to highlight.
  /// Takes precedence over [query] if both are provided.
  final List<TextRange>? matchedRanges;

  /// Base text style for non-highlighted text
  final TextStyle? baseStyle;

  /// Text style for highlighted portions.
  /// If not provided, uses [baseStyle] with [highlightColor] background.
  final TextStyle? highlightStyle;

  /// Background color for highlighted text.
  /// If not provided, uses theme's primaryColor with 30% opacity.
  final Color? highlightColor;

  /// Maximum number of lines to display
  final int? maxLines;

  /// How text overflow should be handled
  final TextOverflow overflow;

  /// Text alignment
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    final ThemeData theme = Theme.of(context);
    final TextStyle effectiveBaseStyle =
        baseStyle ?? theme.textTheme.bodyMedium ?? const TextStyle();

    // Determine highlight color from theme
    final Color effectiveHighlightColor =
        highlightColor ?? theme.primaryColor.withValues(alpha: 0.3);

    // Compute ranges to highlight
    final List<TextRange> ranges = _computeRanges();

    // If no ranges to highlight, return plain text
    if (ranges.isEmpty) {
      return Text(
        text,
        style: effectiveBaseStyle,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    // Build highlighted text spans
    final List<TextSpan> spans = _buildTextSpans(
      ranges: ranges,
      baseStyle: effectiveBaseStyle,
      highlightColor: effectiveHighlightColor,
    );

    return RichText(
      text: TextSpan(children: spans),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
    );
  }

  /// Compute the text ranges to highlight based on query or provided ranges
  List<TextRange> _computeRanges() {
    // If matchedRanges provided, use them directly
    if (matchedRanges != null && matchedRanges!.isNotEmpty) {
      return matchedRanges!;
    }

    // If no query, no ranges to highlight
    if (query == null || query!.isEmpty) {
      return [];
    }

    // Find all occurrences of query in text (case-insensitive)
    return findMatchRanges(text, query!);
  }

  /// Build TextSpan list with highlighted portions
  List<TextSpan> _buildTextSpans({
    required List<TextRange> ranges,
    required TextStyle baseStyle,
    required Color highlightColor,
  }) {
    final List<TextSpan> spans = [];

    // Sort ranges by start position
    final List<TextRange> sortedRanges = List.from(ranges)
      ..sort((a, b) => a.start.compareTo(b.start));

    // Merge overlapping ranges
    final List<TextRange> mergedRanges = _mergeOverlappingRanges(sortedRanges);

    int currentIndex = 0;

    for (final TextRange range in mergedRanges) {
      // Validate range bounds
      final int start = range.start.clamp(0, text.length);
      final int end = range.end.clamp(0, text.length);

      if (start >= end || start < currentIndex) {
        continue;
      }

      // Add non-highlighted text before this range
      if (currentIndex < start) {
        spans.add(
          TextSpan(text: text.substring(currentIndex, start), style: baseStyle),
        );
      }

      // Add highlighted text
      spans.add(
        TextSpan(
          text: text.substring(start, end),
          style:
              highlightStyle ??
              baseStyle.copyWith(
                backgroundColor: highlightColor,
                fontWeight: FontWeight.w600,
              ),
        ),
      );

      currentIndex = end;
    }

    // Add remaining non-highlighted text
    if (currentIndex < text.length) {
      spans.add(TextSpan(text: text.substring(currentIndex), style: baseStyle));
    }

    return spans;
  }

  /// Merge overlapping or adjacent ranges
  List<TextRange> _mergeOverlappingRanges(List<TextRange> ranges) {
    if (ranges.isEmpty) return [];

    final List<TextRange> merged = [];
    TextRange current = ranges.first;

    for (int i = 1; i < ranges.length; i++) {
      final TextRange next = ranges[i];

      if (next.start <= current.end) {
        // Overlapping or adjacent - extend current range
        current = TextRange(
          start: current.start,
          end: next.end > current.end ? next.end : current.end,
        );
      } else {
        // No overlap - add current and start new
        merged.add(current);
        current = next;
      }
    }

    merged.add(current);
    return merged;
  }

  /// Find all occurrences of a query in text (case-insensitive)
  /// Returns a list of TextRange objects for each match.
  static List<TextRange> findMatchRanges(String text, String query) {
    if (text.isEmpty || query.isEmpty) {
      return [];
    }

    final List<TextRange> ranges = [];
    final String lowerText = text.toLowerCase();
    final String lowerQuery = query.toLowerCase();

    int startIndex = 0;
    while (true) {
      final int index = lowerText.indexOf(lowerQuery, startIndex);
      if (index == -1) break;

      ranges.add(TextRange(start: index, end: index + query.length));

      startIndex = index + 1;
    }

    return ranges;
  }

  /// Find match ranges for multiple query tokens.
  /// Useful for "normal" search where all words must match.
  static List<TextRange> findMultiTokenMatchRanges(
    String text,
    List<String> tokens,
  ) {
    final List<TextRange> allRanges = [];

    for (final String token in tokens) {
      allRanges.addAll(findMatchRanges(text, token));
    }

    return allRanges;
  }
}
