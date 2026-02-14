import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/tajweed_entity.dart';

class TajweedTextCache {
  static final LinkedHashMap<int, TextSpan> _cache =
      LinkedHashMap<int, TextSpan>();
  static final LinkedHashMap<int, String> _strippedTextCache =
      LinkedHashMap<int, String>();

  static const int _maxCacheSize = 3000;
  static const int _maxStrippedCacheSize = 5000;

  static TextSpan getProcessedText({
    required String annotationJson,
    required bool showTajweed,
  }) {
    if (annotationJson.isEmpty) {
      return const TextSpan(text: '');
    }

    final int key = annotationJson.hashCode * 31 + showTajweed.hashCode;

    final cached = _cache[key];
    if (cached != null) {
      _cache.remove(key);
      _cache[key] = cached;
      return cached;
    }

    try {
      final result = TajweedEntity.processTajweedText(
        annotationJson: annotationJson,
        showTajweed: showTajweed,
      );

      _cache[key] = result;

      if (_cache.length > _maxCacheSize) {
        _cache.remove(_cache.keys.first);
      }

      return result;
    } catch (e) {
      final strippedText = getStrippedText(annotationJson);
      return TextSpan(text: strippedText);
    }
  }

  static String getStrippedText(String annotationJson) {
    final int key = annotationJson.hashCode;

    final cached = _strippedTextCache[key];
    if (cached != null) {
      _strippedTextCache.remove(key);
      _strippedTextCache[key] = cached;
      return cached;
    }

    final stripped = TajweedEntity.stripTajweedTags(annotationJson);
    _strippedTextCache[key] = stripped;

    if (_strippedTextCache.length > _maxStrippedCacheSize) {
      _strippedTextCache.remove(_strippedTextCache.keys.first);
    }

    return stripped;
  }

  static void clearCache() {
    _cache.clear();
    _strippedTextCache.clear();
  }
}
