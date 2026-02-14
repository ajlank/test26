import '../entities/search_enums.dart';
import '../entities/search_result_entity.dart';
import '../repositories/search_repository.dart';

/// Use case for orchestrating Quran search across different sources
///
/// This use case acts as the main entry point for performing searches,
/// delegating to the appropriate repository method based on the search category.
class SearchAyahsUseCase {
  final SearchRepository _searchRepository;

  SearchAyahsUseCase(this._searchRepository);

  /// Execute search based on the specified category
  ///
  /// [query] - The search query string
  /// [category] - The category to search in (translation, arabic, tafsir)
  /// [searchType] - The type of matching to use (normal, exact, partial)
  /// [translationCodes] - Optional list of translation codes (required for translation search)
  ///
  /// Returns a list of [SearchResultEntity] matching the search criteria
  Future<List<SearchResultEntity>> execute({
    required String query,
    required SearchCategory category,
    required SearchType searchType,
    List<String>? translationCodes,
  }) async {
    // Return empty list for empty queries
    if (query.trim().isEmpty) {
      return [];
    }

    switch (category) {
      case SearchCategory.translation:
        // Use provided translation codes or default to common ones
        final codes = translationCodes ?? ['en'];
        return _searchRepository.searchInTranslation(
          query: query,
          searchType: searchType,
          translationCodes: codes,
        );

      case SearchCategory.arabic:
        return _searchRepository.searchInArabic(
          query: query,
          searchType: searchType,
        );

      case SearchCategory.tafsir:
        return _searchRepository.searchInTafsir(
          query: query,
          searchType: searchType,
        );
    }
  }

  /// Execute search across multiple categories and combine results
  ///
  /// [query] - The search query string
  /// [categories] - List of categories to search in
  /// [searchType] - The type of matching to use
  /// [translationCodes] - Optional translation codes for translation search
  ///
  /// Returns combined list of [SearchResultEntity] from all categories
  Future<List<SearchResultEntity>> executeMultiCategory({
    required String query,
    required List<SearchCategory> categories,
    required SearchType searchType,
    List<String>? translationCodes,
  }) async {
    if (query.trim().isEmpty || categories.isEmpty) {
      return [];
    }

    final results = <SearchResultEntity>[];

    for (final category in categories) {
      final categoryResults = await execute(
        query: query,
        category: category,
        searchType: searchType,
        translationCodes: translationCodes,
      );
      results.addAll(categoryResults);
    }

    // Sort results by surah and ayah for consistent ordering
    results.sort((a, b) {
      final surahCompare = a.surahId.compareTo(b.surahId);
      if (surahCompare != 0) return surahCompare;
      return a.ayahId.compareTo(b.ayahId);
    });

    // Remove duplicates based on surah and ayah
    final seen = <String>{};
    final uniqueResults = <SearchResultEntity>[];

    for (final result in results) {
      final key = '${result.surahId}_${result.ayahId}';
      if (!seen.contains(key)) {
        seen.add(key);
        uniqueResults.add(result);
      }
    }

    return uniqueResults;
  }
}
