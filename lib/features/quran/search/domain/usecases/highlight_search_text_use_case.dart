import 'package:flutter/painting.dart';

import '../entities/search_enums.dart';

/// Use case for generating TextSpan with highlighted search terms
///
/// Supports:
/// - Arabic text normalization (removes diacritics/harakat for matching)
/// - Different search types (normal, exact, partial)
/// - Customizable base and highlight styles
class HighlightSearchTextUseCase {
  /// Execute the highlighting logic
  ///
  /// [text] - The text to search and highlight within
  /// [query] - The search query to highlight
  /// [searchType] - The type of search matching to use
  /// [baseStyle] - Style for non-highlighted text
  /// [highlightStyle] - Style for highlighted matches
  ///
  /// Returns a [TextSpan] with appropriate highlighting applied
  TextSpan execute({
    required String text,
    required String query,
    required SearchType searchType,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
  }) {
    // Return plain text if query is empty
    if (query.trim().isEmpty) {
      return TextSpan(text: text, style: baseStyle);
    }

    // Normalize both text and query for matching
    final normalizedText = normalizeArabicText(text);
    final normalizedQuery = normalizeArabicText(query);

    switch (searchType) {
      case SearchType.exact:
        return _highlightExactMatch(
          originalText: text,
          normalizedText: normalizedText,
          normalizedQuery: normalizedQuery,
          baseStyle: baseStyle,
          highlightStyle: highlightStyle,
        );
      case SearchType.normal:
      case SearchType.partial:
        return _highlightWordMatches(
          originalText: text,
          normalizedText: normalizedText,
          normalizedQuery: normalizedQuery,
          searchType: searchType,
          baseStyle: baseStyle,
          highlightStyle: highlightStyle,
        );
    }
  }

  /// Normalize Arabic text for matching purposes
  ///
  /// Removes:
  /// - Diacritics (harakat): \u064B-\u0652, \u0670
  /// - Quranic annotations: \u06D6-\u06ED
  ///
  /// Normalizes:
  /// - Alef variants: آ أ إ -> ا
  /// - Ya variants: ى -> ي
  /// - Ta marbuta: ة -> ه
  /// - Hamza variants: ئ ؤ -> ء
  String normalizeArabicText(String text) {
    if (text.isEmpty) return text;

    return text
        // Remove basic diacritics (fatha, damma, kasra, sukun, shadda, etc.)
        .replaceAll(RegExp(r'[\u064B-\u0652\u0670]'), '')
        // Remove maddah above
        .replaceAll(RegExp(r'[\u0653]'), '')
        // Remove Quranic annotations
        .replaceAll(RegExp(r'[\u06D6-\u06ED]'), '')
        // Remove extended-A diacritics
        .replaceAll(RegExp(r'[\u08F0-\u08FF]'), '')
        // Normalize Lam-Alef combinations
        .replaceAll(RegExp(r'لآ'), 'لا')
        .replaceAll(RegExp(r'لأ'), 'لا')
        .replaceAll(RegExp(r'لإ'), 'لا')
        // Normalize Alef variants (آ أ إ -> ا)
        .replaceAll(RegExp(r'[آأإ]'), 'ا')
        // Normalize Ta marbuta (ة -> ه)
        .replaceAll(RegExp(r'ة'), 'ه')
        // Normalize Hamza variants (ئ ؤ -> ء)
        .replaceAll(RegExp(r'[ئؤ]'), 'ء')
        // Normalize Ya variants (ى -> ي)
        .replaceAll(RegExp(r'ى'), 'ي');
  }

  /// Highlight exact phrase match
  TextSpan _highlightExactMatch({
    required String originalText,
    required String normalizedText,
    required String normalizedQuery,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
  }) {
    // Find all occurrences of the query in normalized text
    final matches = <_MatchRange>[];
    int startIndex = 0;

    while (true) {
      final index = normalizedText.toLowerCase().indexOf(
        normalizedQuery.toLowerCase(),
        startIndex,
      );
      if (index == -1) break;

      matches.add(_MatchRange(index, index + normalizedQuery.length));
      startIndex = index + 1;
    }

    if (matches.isEmpty) {
      return TextSpan(text: originalText, style: baseStyle);
    }

    return _buildHighlightedSpan(
      originalText: originalText,
      matches: matches,
      baseStyle: baseStyle,
      highlightStyle: highlightStyle,
    );
  }

  /// Highlight individual word matches (for normal and partial search)
  TextSpan _highlightWordMatches({
    required String originalText,
    required String normalizedText,
    required String normalizedQuery,
    required SearchType searchType,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
  }) {
    // Split query into words
    final queryWords = normalizedQuery
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();

    if (queryWords.isEmpty) {
      return TextSpan(text: originalText, style: baseStyle);
    }

    // Find all matches for each word
    final allMatches = <_MatchRange>[];

    for (final word in queryWords) {
      int startIndex = 0;
      while (true) {
        final index = normalizedText.toLowerCase().indexOf(
          word.toLowerCase(),
          startIndex,
        );
        if (index == -1) break;

        allMatches.add(_MatchRange(index, index + word.length));
        startIndex = index + 1;
      }
    }

    if (allMatches.isEmpty) {
      return TextSpan(text: originalText, style: baseStyle);
    }

    // Sort and merge overlapping matches
    final mergedMatches = _mergeOverlappingMatches(allMatches);

    return _buildHighlightedSpan(
      originalText: originalText,
      matches: mergedMatches,
      baseStyle: baseStyle,
      highlightStyle: highlightStyle,
    );
  }

  /// Merge overlapping match ranges
  List<_MatchRange> _mergeOverlappingMatches(List<_MatchRange> matches) {
    if (matches.isEmpty) return [];

    // Sort by start position
    final sorted = List<_MatchRange>.from(matches)
      ..sort((a, b) => a.start.compareTo(b.start));

    final merged = <_MatchRange>[sorted.first];

    for (int i = 1; i < sorted.length; i++) {
      final current = sorted[i];
      final last = merged.last;

      if (current.start <= last.end) {
        // Overlapping or adjacent, merge them
        merged[merged.length - 1] = _MatchRange(
          last.start,
          current.end > last.end ? current.end : last.end,
        );
      } else {
        merged.add(current);
      }
    }

    return merged;
  }

  /// Build the final TextSpan with highlighted portions
  TextSpan _buildHighlightedSpan({
    required String originalText,
    required List<_MatchRange> matches,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
  }) {
    final spans = <TextSpan>[];
    int lastEnd = 0;

    for (final match in matches) {
      // Ensure we don't go out of bounds
      final start = match.start.clamp(0, originalText.length);
      final end = match.end.clamp(0, originalText.length);

      // Add non-highlighted text before this match
      if (start > lastEnd) {
        spans.add(
          TextSpan(
            text: originalText.substring(lastEnd, start),
            style: baseStyle,
          ),
        );
      }

      // Add highlighted match
      if (end > start) {
        spans.add(
          TextSpan(
            text: originalText.substring(start, end),
            style: highlightStyle,
          ),
        );
      }

      lastEnd = end;
    }

    // Add remaining text after last match
    if (lastEnd < originalText.length) {
      spans.add(
        TextSpan(text: originalText.substring(lastEnd), style: baseStyle),
      );
    }

    return TextSpan(children: spans);
  }
}

/// Helper class to represent a match range
class _MatchRange {
  final int start;
  final int end;

  const _MatchRange(this.start, this.end);
}
