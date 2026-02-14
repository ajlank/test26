import 'dart:ui' show TextRange;

import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/search_type_enum.dart';

/// Helper class for calculating hadith search relevance scores.
///
/// This class provides methods to:
/// - Calculate relevance scores for search results
/// - Calculate text density (matched chars / total chars)
/// - Find matched text ranges for highlighting
/// - Tokenize search queries
///
/// Scoring weights:
/// - Exact match in Bangla text: 1200 points
/// - Exact match in Arabic text: 1100 points
/// - Token match in Bangla: 80 points
/// - Token match in Arabic: 65 points
/// - Consecutive token bonus: +150 points
/// - Early match bonus: +100 points
///
/// Results should be sorted by: Score -> Density -> Book ID -> Hadith ID
class HadithRelevanceHelper {
  HadithRelevanceHelper._();

  // Scoring weights
  static const double _exactMatchBanglaScore = 1200.0;
  static const double _exactMatchArabicScore = 1100.0;
  static const double _tokenMatchBanglaScore = 80.0;
  static const double _tokenMatchArabicScore = 65.0;
  static const double _consecutiveTokenBonus = 150.0;
  static const double _earlyMatchBonus = 100.0;

  // Position threshold for early match bonus (first 20% of text)
  static const double _earlyMatchThreshold = 0.2;

  /// Calculates the relevance score for a hadith based on the search query.
  ///
  /// The score is calculated based on:
  /// - Exact phrase matches in Bangla and Arabic text
  /// - Individual token matches
  /// - Consecutive token bonuses
  /// - Early match position bonuses
  ///
  /// [hadith] The hadith entity to score
  /// [query] The search query string
  /// [searchType] The type of search being performed
  ///
  /// Returns a relevance score where higher values indicate better matches
  static double calculateRelevance(
    HadithDetailEntity hadith,
    String query,
    HadithSearchType searchType,
  ) {
    if (query.isEmpty) return 0.0;

    final String normalizedQuery = query.toLowerCase().trim();
    final String? banglaText = hadith.content?.toLowerCase();
    final String? arabicText = hadith.arabicText?.toLowerCase();
    final String? arabicTextNoDiacritics = hadith.arabicTextWithoutDiacritics
        ?.toLowerCase();

    double score = 0.0;

    // Handle number search type
    if (searchType == HadithSearchType.number) {
      final int? queryNumber = int.tryParse(normalizedQuery);
      if (queryNumber != null && hadith.hadithId == queryNumber) {
        return _exactMatchBanglaScore *
            2; // Highest priority for exact number match
      }
      return 0.0;
    }

    // Check for exact phrase matches
    if (searchType == HadithSearchType.full) {
      if (banglaText != null && banglaText.contains(normalizedQuery)) {
        score += _exactMatchBanglaScore;
        score += _calculateEarlyMatchBonus(banglaText, normalizedQuery);
      }
      if (arabicText != null && arabicText.contains(normalizedQuery)) {
        score += _exactMatchArabicScore;
        score += _calculateEarlyMatchBonus(arabicText, normalizedQuery);
      }
      if (arabicTextNoDiacritics != null &&
          arabicTextNoDiacritics.contains(normalizedQuery)) {
        score += _exactMatchArabicScore;
      }
      return score;
    }

    // Token-based scoring for normal and partial search types
    final List<String> tokens = tokenize(normalizedQuery);
    if (tokens.isEmpty) return 0.0;

    // Calculate Bangla text score
    if (banglaText != null) {
      score += _calculateTokenScore(
        banglaText,
        tokens,
        _tokenMatchBanglaScore,
        searchType,
      );
    }

    // Calculate Arabic text score
    if (arabicText != null) {
      score += _calculateTokenScore(
        arabicText,
        tokens,
        _tokenMatchArabicScore,
        searchType,
      );
    }

    // Also check Arabic text without diacritics
    if (arabicTextNoDiacritics != null) {
      score += _calculateTokenScore(
        arabicTextNoDiacritics,
        tokens,
        _tokenMatchArabicScore * 0.8, // Slightly lower weight
        searchType,
      );
    }

    return score;
  }

  /// Calculates token-based score for a given text.
  static double _calculateTokenScore(
    String text,
    List<String> tokens,
    double baseScore,
    HadithSearchType searchType,
  ) {
    double score = 0.0;
    int matchedTokens = 0;
    int lastMatchEnd = -1;

    for (final String token in tokens) {
      if (token.isEmpty) continue;

      final int matchIndex = text.indexOf(token);
      if (matchIndex != -1) {
        matchedTokens++;
        score += baseScore;

        // Check for consecutive tokens and add bonus
        if (lastMatchEnd != -1 && matchIndex <= lastMatchEnd + 2) {
          score += _consecutiveTokenBonus;
        }

        // Check for early match bonus
        if (matchIndex < text.length * _earlyMatchThreshold) {
          score += _earlyMatchBonus;
        }

        lastMatchEnd = matchIndex + token.length;
      }
    }

    // For normal search (AND), require all tokens to match
    if (searchType == HadithSearchType.normal &&
        matchedTokens < tokens.length) {
      return 0.0;
    }

    // For partial search (OR), any match is valid
    // Score is already calculated based on individual matches

    return score;
  }

  /// Calculates early match bonus based on position.
  static double _calculateEarlyMatchBonus(String text, String query) {
    final int matchIndex = text.indexOf(query);
    if (matchIndex != -1 && matchIndex < text.length * _earlyMatchThreshold) {
      return _earlyMatchBonus;
    }
    return 0.0;
  }

  /// Calculates the density of matched characters in the text.
  ///
  /// Density is calculated as: matched characters / total characters
  ///
  /// [text] The text to analyze
  /// [query] The search query
  ///
  /// Returns a value between 0.0 and 1.0
  static double calculateDensity(String text, String query) {
    if (text.isEmpty || query.isEmpty) return 0.0;

    final String normalizedText = text.toLowerCase();
    final String normalizedQuery = query.toLowerCase().trim();
    final List<String> tokens = tokenize(normalizedQuery);

    if (tokens.isEmpty) return 0.0;

    int totalMatchedChars = 0;
    final Set<int> matchedPositions = {};

    // Find all matched positions to avoid counting overlaps
    for (final String token in tokens) {
      if (token.isEmpty) continue;

      int searchStart = 0;
      while (true) {
        final int index = normalizedText.indexOf(token, searchStart);
        if (index == -1) break;

        for (int i = index; i < index + token.length; i++) {
          matchedPositions.add(i);
        }
        searchStart = index + 1;
      }
    }

    totalMatchedChars = matchedPositions.length;

    return totalMatchedChars / normalizedText.length;
  }

  /// Finds all text ranges that match the search query.
  ///
  /// Used for highlighting matched portions of text in the UI.
  ///
  /// [text] The text to search in
  /// [query] The search query
  ///
  /// Returns a list of [TextRange] objects representing matched portions
  static List<TextRange> findMatchedRanges(String text, String query) {
    if (text.isEmpty || query.isEmpty) return [];

    final String normalizedText = text.toLowerCase();
    final String normalizedQuery = query.toLowerCase().trim();
    final List<String> tokens = tokenize(normalizedQuery);

    if (tokens.isEmpty) return [];

    final List<TextRange> ranges = [];

    // First try to find exact phrase match
    int searchStart = 0;
    while (true) {
      final int index = normalizedText.indexOf(normalizedQuery, searchStart);
      if (index == -1) break;

      ranges.add(TextRange(start: index, end: index + normalizedQuery.length));
      searchStart = index + 1;
    }

    // If no exact match found, find individual token matches
    if (ranges.isEmpty) {
      for (final String token in tokens) {
        if (token.isEmpty) continue;

        searchStart = 0;
        while (true) {
          final int index = normalizedText.indexOf(token, searchStart);
          if (index == -1) break;

          ranges.add(TextRange(start: index, end: index + token.length));
          searchStart = index + 1;
        }
      }
    }

    // Sort ranges by start position
    ranges.sort((a, b) => a.start.compareTo(b.start));

    // Merge overlapping ranges
    return _mergeOverlappingRanges(ranges);
  }

  /// Merges overlapping text ranges into non-overlapping ranges.
  static List<TextRange> _mergeOverlappingRanges(List<TextRange> ranges) {
    if (ranges.isEmpty) return [];

    final List<TextRange> merged = [];
    TextRange current = ranges.first;

    for (int i = 1; i < ranges.length; i++) {
      final TextRange next = ranges[i];

      if (next.start <= current.end) {
        // Ranges overlap, merge them
        current = TextRange(
          start: current.start,
          end: next.end > current.end ? next.end : current.end,
        );
      } else {
        // No overlap, add current and move to next
        merged.add(current);
        current = next;
      }
    }

    merged.add(current);
    return merged;
  }

  /// Tokenizes a search query into individual words/tokens.
  ///
  /// Handles both space-separated and punctuation-separated tokens.
  ///
  /// [text] The text to tokenize
  ///
  /// Returns a list of non-empty tokens
  static List<String> tokenize(String text) {
    if (text.isEmpty) return [];

    // Split by whitespace and common punctuation
    final RegExp splitPattern = RegExp(r'[\s,;.!?\-]+');
    final List<String> tokens = text
        .toLowerCase()
        .trim()
        .split(splitPattern)
        .where((token) => token.isNotEmpty)
        .toList();

    return tokens;
  }

  /// Compares two search results for sorting.
  ///
  /// Sort order: Score (desc) -> Density (desc) -> Book ID (asc) -> Hadith ID (asc)
  ///
  /// Returns negative if [a] should come before [b], positive if after, 0 if equal
  static int compareResults(
    double scoreA,
    double densityA,
    int bookIdA,
    int hadithIdA,
    double scoreB,
    double densityB,
    int bookIdB,
    int hadithIdB,
  ) {
    // First compare by score (descending)
    if (scoreA != scoreB) {
      return scoreB.compareTo(scoreA);
    }

    // Then by density (descending)
    if (densityA != densityB) {
      return densityB.compareTo(densityA);
    }

    // Then by book ID (ascending)
    if (bookIdA != bookIdB) {
      return bookIdA.compareTo(bookIdB);
    }

    // Finally by hadith ID (ascending)
    return hadithIdA.compareTo(hadithIdB);
  }
}
