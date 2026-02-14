import 'dart:convert';

import 'package:one_ummah/core/services/local_cache_service.dart';

/// Abstract interface for search history data source
abstract class SearchHistoryDataSource {
  /// Save a search query to history
  /// Moves existing query to top if it already exists
  Future<void> saveSearchQuery(String query);

  /// Get search history ordered by most recent first
  /// [limit] - Maximum number of items to return (default: 10)
  Future<List<String>> getSearchHistory({int limit = 10});

  /// Get suggestions based on a prefix
  /// Returns queries that start with the given prefix
  /// [prefix] - The prefix to match
  /// [limit] - Maximum number of suggestions (default: 3)
  Future<List<String>> getSuggestions(String prefix, {int limit = 3});

  /// Clear all search history
  Future<void> clearHistory();
}

/// Implementation of SearchHistoryDataSource using LocalCacheService
class SearchHistoryDataSourceImpl implements SearchHistoryDataSource {
  final LocalCacheService _cacheService;

  /// Key for storing hadith search history in cache
  static const String _historyKey = 'hadith_search_history';

  /// Maximum number of stored queries
  static const int _maxStoredQueries = 20;

  SearchHistoryDataSourceImpl(this._cacheService);

  @override
  Future<void> saveSearchQuery(String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) return;

    // Get current history
    final history = await _getHistoryList();

    // Remove existing occurrence (to move it to top)
    history.remove(trimmedQuery);

    // Add to the beginning
    history.insert(0, trimmedQuery);

    // Limit to max stored queries
    if (history.length > _maxStoredQueries) {
      history.removeRange(_maxStoredQueries, history.length);
    }

    // Save back to cache
    await _saveHistoryList(history);
  }

  @override
  Future<List<String>> getSearchHistory({int limit = 10}) async {
    final history = await _getHistoryList();
    if (history.length <= limit) {
      return history;
    }
    return history.sublist(0, limit);
  }

  @override
  Future<List<String>> getSuggestions(String prefix, {int limit = 3}) async {
    if (prefix.trim().isEmpty) return [];

    final lowerPrefix = prefix.toLowerCase().trim();
    final history = await _getHistoryList();

    // Filter history items that start with the prefix
    final suggestions = history
        .where((query) => query.toLowerCase().startsWith(lowerPrefix))
        .take(limit)
        .toList();

    return suggestions;
  }

  @override
  Future<void> clearHistory() async {
    await _cacheService.deleteData(key: _historyKey);
  }

  /// Get the history list from cache
  Future<List<String>> _getHistoryList() async {
    try {
      final jsonString = _cacheService.getData<String>(key: _historyKey);
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final decoded = jsonDecode(jsonString);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Save the history list to cache
  Future<void> _saveHistoryList(List<String> history) async {
    final jsonString = jsonEncode(history);
    await _cacheService.saveData(key: _historyKey, value: jsonString);
  }
}
