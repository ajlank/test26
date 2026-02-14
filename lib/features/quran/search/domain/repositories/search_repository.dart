import '../entities/recent_search_entity.dart';
import '../entities/search_enums.dart';
import '../entities/search_result_entity.dart';

/// Abstract repository interface for Quran search operations
abstract class SearchRepository {
  /// Search for a query within translation texts
  ///
  /// [query] - The search query string
  /// [searchType] - The type of matching to use (normal, exact, partial)
  /// [translationCodes] - List of translation file codes to search in
  Future<List<SearchResultEntity>> searchInTranslation({
    required String query,
    required SearchType searchType,
    required List<String> translationCodes,
  });

  /// Search for a query within Arabic text
  ///
  /// [query] - The search query string
  /// [searchType] - The type of matching to use (normal, exact, partial)
  Future<List<SearchResultEntity>> searchInArabic({
    required String query,
    required SearchType searchType,
  });

  /// Search for a query within tafsir/commentary texts
  ///
  /// [query] - The search query string
  /// [searchType] - The type of matching to use (normal, exact, partial)
  Future<List<SearchResultEntity>> searchInTafsir({
    required String query,
    required SearchType searchType,
  });

  /// Retrieve the list of recent searches
  Future<List<RecentSearchEntity>> getRecentSearches();

  /// Save a search to the recent searches list
  ///
  /// [search] - The recent search entity to save
  Future<void> saveRecentSearch(RecentSearchEntity search);

  /// Clear all recent searches
  Future<void> clearRecentSearches();
}
