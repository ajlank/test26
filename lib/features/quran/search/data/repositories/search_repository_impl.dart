import 'dart:convert';

import '../../../../../core/services/local_cache_service.dart';
import '../../../quran_home/data/repositories/surah_repository.dart';
import '../../domain/entities/recent_search_entity.dart';
import '../../domain/entities/search_enums.dart';
import '../../domain/entities/search_result_entity.dart';
import '../../domain/repositories/search_repository.dart';
import '../../domain/usecases/build_search_condition_use_case.dart';
import '../data_sources/search_local_data_source.dart';
import '../services/search_cache_service.dart';

/// Cache key for recent searches storage
const String _recentSearchesCacheKey = 'quran_recent_searches';

/// Maximum number of recent searches to store
const int _maxRecentSearches = 20;

/// Implementation of [SearchRepository] that uses local database and caching.
///
/// This repository:
/// - Uses [SearchLocalDataSource] for database queries
/// - Caches results using [SearchCacheService] to improve performance
/// - Uses [BuildSearchConditionUseCase] to generate SQL conditions
/// - Retrieves surah names from [SurahRepository]
/// - Persists recent searches using [LocalCacheService]
class SearchRepositoryImpl implements SearchRepository {
  final SearchLocalDataSource _dataSource;
  final SearchCacheService _cacheService;
  final BuildSearchConditionUseCase _buildConditionUseCase;
  final SurahRepository _surahRepository;
  final LocalCacheService _localCacheService;

  SearchRepositoryImpl(
    this._dataSource,
    this._cacheService,
    this._buildConditionUseCase,
    this._surahRepository,
    this._localCacheService,
  );

  @override
  Future<List<SearchResultEntity>> searchInTranslation({
    required String query,
    required SearchType searchType,
    required List<String> translationCodes,
  }) async {
    // Check cache first
    final cachedResults = _cacheService.getCached(
      query: query,
      type: searchType,
      category: SearchCategory.translation,
      translations: translationCodes,
    );

    if (cachedResults != null) {
      return cachedResults;
    }

    // Ensure surah data is loaded for mapping
    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    // Determine which translation columns to search
    final searchEn = translationCodes.contains('en');
    final searchBn = translationCodes.contains('bn');

    List<SearchResultEntity> results = [];

    if (searchEn && searchBn) {
      // Search both translations
      results = await _searchBothTranslations(query, searchType);
    } else if (searchEn) {
      // Search English only
      results = await _searchSingleTranslation(query, searchType, 'tr_en');
    } else if (searchBn) {
      // Search Bengali only
      results = await _searchSingleTranslation(query, searchType, 'tr_bn');
    }

    // Cache the results
    _cacheService.cache(
      query: query,
      type: searchType,
      category: SearchCategory.translation,
      translations: translationCodes,
      results: results,
    );

    return results;
  }

  @override
  Future<List<SearchResultEntity>> searchInArabic({
    required String query,
    required SearchType searchType,
  }) async {
    // Check cache first
    final cachedResults = _cacheService.getCached(
      query: query,
      type: searchType,
      category: SearchCategory.arabic,
      translations: const [],
    );

    if (cachedResults != null) {
      return cachedResults;
    }

    // Ensure surah data is loaded for mapping
    if (!_surahRepository.isCached) {
      await _surahRepository.getAllSurahs();
    }

    // Build the search condition for Arabic text (clean column)
    final condition = _buildConditionUseCase.execute(
      query: query,
      searchType: searchType,
      fieldName: 'clean',
    );

    // Execute the search
    final dbResults = await _dataSource.searchInArabic(
      whereCondition: condition.whereCondition,
      args: condition.args,
    );

    // Map database results to entities
    final results = dbResults.map((ayahData) {
      final surah = _surahRepository.getSurahBySerialSync(ayahData.surahId);

      return SearchResultEntity(
        surahId: ayahData.surahId,
        ayahId: ayahData.ayahId,
        surahName: surah?.nameEn ?? 'Surah ${ayahData.surahId}',
        surahNameArabic: surah?.name ?? '',
        arabicText: ayahData.clean,
        matchedText: ayahData.clean,
        matchSource: SearchCategory.arabic,
      );
    }).toList();

    // Cache the results
    _cacheService.cache(
      query: query,
      type: searchType,
      category: SearchCategory.arabic,
      translations: const [],
      results: results,
    );

    return results;
  }

  @override
  Future<List<SearchResultEntity>> searchInTafsir({
    required String query,
    required SearchType searchType,
  }) async {
    // Tafsir search is not yet implemented
    // Will be added when tafsir database is integrated
    return [];
  }

  @override
  Future<List<RecentSearchEntity>> getRecentSearches() async {
    final jsonString = _localCacheService.getData<String>(
      key: _recentSearchesCacheKey,
    );

    if (jsonString == null) return [];

    try {
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      return jsonList
          .map(
            (json) => RecentSearchEntity.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveRecentSearch(RecentSearchEntity search) async {
    final recentSearches = await getRecentSearches();

    // Remove duplicate if exists (same query, type, and category)
    recentSearches.removeWhere(
      (s) =>
          s.query == search.query &&
          s.searchType == search.searchType &&
          s.searchCategory == search.searchCategory,
    );

    // Add new search at the beginning
    recentSearches.insert(0, search);

    // Limit to max recent searches
    if (recentSearches.length > _maxRecentSearches) {
      recentSearches.removeRange(_maxRecentSearches, recentSearches.length);
    }

    // Save to cache
    final jsonList = recentSearches.map((s) => s.toJson()).toList();
    await _localCacheService.saveData(
      key: _recentSearchesCacheKey,
      value: jsonEncode(jsonList),
    );
  }

  @override
  Future<void> clearRecentSearches() async {
    await _localCacheService.deleteData(key: _recentSearchesCacheKey);
  }

  /// Searches in a single translation column.
  Future<List<SearchResultEntity>> _searchSingleTranslation(
    String query,
    SearchType searchType,
    String translationColumn,
  ) async {
    // Build the search condition
    final condition = _buildConditionUseCase.execute(
      query: query,
      searchType: searchType,
      fieldName: translationColumn,
    );

    // Execute the search
    final dbResults = await _dataSource.searchInTranslation(
      whereCondition: condition.whereCondition,
      args: condition.args,
      translationColumn: translationColumn,
    );

    // Map database results to entities
    return dbResults.map((ayahData) {
      final surah = _surahRepository.getSurahBySerialSync(ayahData.surahId);
      final matchedText = translationColumn == 'tr_en'
          ? ayahData.trEn
          : ayahData.trBn;

      return SearchResultEntity(
        surahId: ayahData.surahId,
        ayahId: ayahData.ayahId,
        surahName: surah?.nameEn ?? 'Surah ${ayahData.surahId}',
        surahNameArabic: surah?.name ?? '',
        arabicText: ayahData.clean,
        matchedText: matchedText,
        matchSource: SearchCategory.translation,
      );
    }).toList();
  }

  /// Searches in both English and Bengali translations.
  Future<List<SearchResultEntity>> _searchBothTranslations(
    String query,
    SearchType searchType,
  ) async {
    // Build conditions for both columns
    final conditionEn = _buildConditionUseCase.execute(
      query: query,
      searchType: searchType,
      fieldName: 'tr_en',
    );

    final conditionBn = _buildConditionUseCase.execute(
      query: query,
      searchType: searchType,
      fieldName: 'tr_bn',
    );

    // Execute the search across both translations
    final dbResults = await _dataSource.searchInAllTranslations(
      whereConditionEn: conditionEn.whereCondition,
      whereConditionBn: conditionBn.whereCondition,
      argsEn: conditionEn.args,
      argsBn: conditionBn.args,
    );

    // Map database results to entities
    // Determine which translation matched for each result
    return dbResults.map((ayahData) {
      final surah = _surahRepository.getSurahBySerialSync(ayahData.surahId);

      // Check which translation contains the match and determine matched text
      // Prefer English if it matches, otherwise use Bengali
      final queryLower = query.toLowerCase();
      final matchedText = ayahData.trEn.toLowerCase().contains(queryLower)
          ? ayahData.trEn
          : ayahData.trBn;

      return SearchResultEntity(
        surahId: ayahData.surahId,
        ayahId: ayahData.ayahId,
        surahName: surah?.nameEn ?? 'Surah ${ayahData.surahId}',
        surahNameArabic: surah?.name ?? '',
        arabicText: ayahData.clean,
        matchedText: matchedText,
        matchSource: SearchCategory.translation,
      );
    }).toList();
  }
}
