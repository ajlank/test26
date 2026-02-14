import 'package:flutter/widgets.dart';
import 'package:one_ummah/shared/external_libs/lru_map/lru_map.dart';

/// Generic content card cache manager using LRU strategy
/// Caches built widgets to improve scrolling performance
/// Can be used for Dua cards, Ruqyah cards, Quran verses, etc.
///
/// Usage:
/// ```dart
/// final cache = ContentCardCacheManager.instance;
/// final cached = cache.getCachedWidget(itemId: 123, config: {...});
/// ```
class ContentCardCacheManager {
  // Singleton pattern
  static final ContentCardCacheManager _instance =
      ContentCardCacheManager._internal();
  static ContentCardCacheManager get instance => _instance;

  ContentCardCacheManager._internal();

  // LRU cache with max 100 widgets
  final _widgetCache = LruMap<String, Widget>(maximumSize: 100);

  /// Build cache key from item ID and configuration
  String _buildKey(int itemId, Map<String, dynamic> config) {
    final configHash = config.entries
        .map((e) => '${e.key}:${e.value}')
        .join('|')
        .hashCode;
    return '$itemId-${configHash.toRadixString(16)}';
  }

  /// Get cached widget if exists
  Widget? getCachedWidget({
    required int itemId,
    required Map<String, dynamic> config,
  }) {
    final key = _buildKey(itemId, config);
    return _widgetCache[key];
  }

  /// Cache a widget
  void cacheWidget({
    required int itemId,
    required Widget widget,
    required Map<String, dynamic> config,
  }) {
    final key = _buildKey(itemId, config);
    _widgetCache[key] = widget;
  }

  /// Check if widget is cached
  bool isCached({required int itemId, required Map<String, dynamic> config}) {
    final key = _buildKey(itemId, config);
    return _widgetCache.containsKey(key);
  }

  /// Invalidate cache for specific item
  /// Useful when item data changes (e.g., bookmark status)
  void invalidateItem({required int itemId}) {
    final keysToRemove = _widgetCache.keys
        .where((key) => key.startsWith('$itemId-'))
        .toList();

    for (final key in keysToRemove) {
      _widgetCache.remove(key);
    }
  }

  /// Clear all cached widgets
  void clearAll() {
    _widgetCache.clear();
  }

  /// Get cache statistics
  Map<String, dynamic> getCacheStats() {
    return {
      'cacheSize': _widgetCache.length,
      'maxSize': _widgetCache.maximumSize,
      'hitRate': _calculateHitRate(),
    };
  }

  // Track cache hits/misses for statistics (future enhancement)
  int _cacheHits = 0;
  int _cacheMisses = 0;

  /// Calculate cache hit rate
  double _calculateHitRate() {
    final total = _cacheHits + _cacheMisses;
    if (total == 0) return 0.0;
    return _cacheHits / total;
  }

  /// Reset cache statistics
  void resetStats() {
    _cacheHits = 0;
    _cacheMisses = 0;
  }
}
