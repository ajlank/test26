import '../../domain/entities/search_enums.dart';
import '../../domain/entities/search_result_entity.dart';

/// Service for caching search results using an LRU (Least Recently Used) eviction strategy.
///
/// This cache stores search results keyed by a combination of:
/// - Query string (lowercase)
/// - Search type
/// - Search category
/// - Selected translations
///
/// The cache has a maximum size of [maxCacheSize] entries. When the cache is full,
/// the least recently used entry is evicted to make room for new entries.
class SearchCacheService {
  /// Internal cache storage mapping keys to search results
  final Map<String, List<SearchResultEntity>> _cache = {};

  /// Tracks the order of key access for LRU eviction
  final List<String> _accessOrder = [];

  /// Maximum number of entries the cache can hold
  static const int maxCacheSize = 100;

  /// Builds a unique cache key from search parameters.
  ///
  /// Format: `query|searchType|category|translations`
  ///
  /// Example: `"mercy"|0|0|en,bn`
  String _buildKey(
    String query,
    SearchType type,
    SearchCategory category,
    List<String> translations,
  ) {
    final sortedTranslations = List<String>.from(translations)..sort();
    return '${query.toLowerCase()}|${type.index}|${category.index}|${sortedTranslations.join(",")}';
  }

  /// Retrieves cached search results for the given search parameters.
  ///
  /// Returns null if no cached results exist for the given parameters.
  /// Updates the access order if the key exists (moves to most recently used).
  ///
  /// [query] - The search query string
  /// [type] - The search type (normal, exact, partial)
  /// [category] - The search category (translation, tafsir, arabic)
  /// [translations] - List of translation codes
  List<SearchResultEntity>? getCached({
    required String query,
    required SearchType type,
    required SearchCategory category,
    required List<String> translations,
  }) {
    final key = _buildKey(query, type, category, translations);

    if (_cache.containsKey(key)) {
      // Update access order (move to end = most recently used)
      _accessOrder.remove(key);
      _accessOrder.add(key);
      return _cache[key];
    }

    return null;
  }

  /// Caches search results for the given search parameters.
  ///
  /// If the cache is at maximum capacity, the least recently used entry
  /// is evicted before adding the new entry.
  ///
  /// [query] - The search query string
  /// [type] - The search type (normal, exact, partial)
  /// [category] - The search category (translation, tafsir, arabic)
  /// [translations] - List of translation codes
  /// [results] - The search results to cache
  void cache({
    required String query,
    required SearchType type,
    required SearchCategory category,
    required List<String> translations,
    required List<SearchResultEntity> results,
  }) {
    final key = _buildKey(query, type, category, translations);

    // If key already exists, remove from access order (will be re-added at end)
    if (_cache.containsKey(key)) {
      _accessOrder.remove(key);
    } else if (_cache.length >= maxCacheSize) {
      // Evict least recently used entry
      _evictLeastRecentlyUsed();
    }

    // Add to cache and update access order
    _cache[key] = results;
    _accessOrder.add(key);
  }

  /// Clears a specific entry from the cache.
  ///
  /// [key] - The exact cache key to remove
  void clear(String key) {
    _cache.remove(key);
    _accessOrder.remove(key);
  }

  /// Clears a cache entry by rebuilding the key from search parameters.
  ///
  /// [query] - The search query string
  /// [type] - The search type (normal, exact, partial)
  /// [category] - The search category (translation, tafsir, arabic)
  /// [translations] - List of translation codes
  void clearByParams({
    required String query,
    required SearchType type,
    required SearchCategory category,
    required List<String> translations,
  }) {
    final key = _buildKey(query, type, category, translations);
    clear(key);
  }

  /// Clears all entries from the cache.
  void clearAll() {
    _cache.clear();
    _accessOrder.clear();
  }

  /// Evicts the least recently used cache entry.
  ///
  /// The LRU entry is the first element in [_accessOrder] since
  /// we always add/move accessed keys to the end of the list.
  void _evictLeastRecentlyUsed() {
    if (_accessOrder.isNotEmpty) {
      final lruKey = _accessOrder.removeAt(0);
      _cache.remove(lruKey);
    }
  }

  /// Returns the current number of cached entries.
  int get size => _cache.length;

  /// Returns whether the cache is empty.
  bool get isEmpty => _cache.isEmpty;

  /// Returns whether the cache is at maximum capacity.
  bool get isFull => _cache.length >= maxCacheSize;
}
