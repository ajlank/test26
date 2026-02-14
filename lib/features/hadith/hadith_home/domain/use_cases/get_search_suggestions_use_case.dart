import 'package:one_ummah/features/hadith/hadith_home/data/datasources/search_history_datasource.dart';

/// Use case for getting search suggestions
///
/// Combines search history with popular/recent terms to provide
/// relevant suggestions as the user types.
class GetSearchSuggestionsUseCase {
  final SearchHistoryDataSource _searchHistoryDataSource;

  /// Popular search terms for hadith
  /// These are common topics users search for
  static const List<String> _popularTerms = [
    'prayer',
    'fasting',
    'zakat',
    'hajj',
    'salah',
    'ramadan',
    'prophet',
    'jannah',
    'paradise',
    'mercy',
    'patience',
    'charity',
    'quran',
    'dua',
    'forgiveness',
  ];

  GetSearchSuggestionsUseCase(this._searchHistoryDataSource);

  /// Execute the use case to get search suggestions
  ///
  /// [prefix] - The current search text to match against
  /// [maxSuggestions] - Maximum number of suggestions to return (default: 5)
  ///
  /// Returns a list of suggestions combining:
  /// 1. Matching items from search history (prioritized)
  /// 2. Matching popular terms
  Future<List<String>> call({
    required String prefix,
    int maxSuggestions = 5,
  }) async {
    final trimmedPrefix = prefix.trim();

    // If prefix is empty, return recent history items
    if (trimmedPrefix.isEmpty) {
      return await _searchHistoryDataSource.getSearchHistory(
        limit: maxSuggestions,
      );
    }

    final lowerPrefix = trimmedPrefix.toLowerCase();
    final Set<String> suggestions = {};

    // Get matching items from search history (prioritized)
    final historySuggestions = await _searchHistoryDataSource.getSuggestions(
      trimmedPrefix,
      limit: maxSuggestions,
    );
    suggestions.addAll(historySuggestions);

    // If we need more suggestions, add from popular terms
    if (suggestions.length < maxSuggestions) {
      final matchingPopularTerms = _popularTerms
          .where((term) => term.toLowerCase().startsWith(lowerPrefix))
          .where((term) => !suggestions.contains(term))
          .take(maxSuggestions - suggestions.length);
      suggestions.addAll(matchingPopularTerms);
    }

    // Also add terms that contain the prefix (not just start with)
    if (suggestions.length < maxSuggestions) {
      final containingPopularTerms = _popularTerms
          .where(
            (term) =>
                term.toLowerCase().contains(lowerPrefix) &&
                !term.toLowerCase().startsWith(lowerPrefix),
          )
          .where((term) => !suggestions.contains(term))
          .take(maxSuggestions - suggestions.length);
      suggestions.addAll(containingPopularTerms);
    }

    return suggestions.take(maxSuggestions).toList();
  }

  /// Get recent search history without any prefix matching
  ///
  /// [limit] - Maximum number of items to return (default: 5)
  Future<List<String>> getRecentSearches({int limit = 5}) async {
    return await _searchHistoryDataSource.getSearchHistory(limit: limit);
  }

  /// Save a search query to history
  Future<void> saveSearchQuery(String query) async {
    await _searchHistoryDataSource.saveSearchQuery(query);
  }

  /// Clear all search history
  Future<void> clearHistory() async {
    await _searchHistoryDataSource.clearHistory();
  }
}
