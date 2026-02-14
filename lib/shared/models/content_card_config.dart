import 'package:flutter/material.dart';

/// Generic configuration for content cards (Dua, Ruqyah, etc.)
/// Reduces parameter clutter and provides clean API
///
/// Usage:
/// ```dart
/// final config = ContentCardConfig(
///   itemId: dua.id,
///   showArabic: true,
///   showTranslation: true,
/// );
/// ```
class ContentCardConfig {
  final int itemId;
  final bool showArabic;
  final bool showTranslation;
  final bool showTransliteration;
  final bool showNarrator;
  final bool showReference;
  final bool showTashkeel;
  final bool isBookmarked;
  final bool isPinned;
  final int bookmarkCount;
  final String? searchQuery;
  final bool isCurrent;
  final double arabicFontSize;
  final double translationFontSize;

  const ContentCardConfig({
    required this.itemId,
    this.showArabic = true,
    this.showTranslation = true,
    this.showTransliteration = true,
    this.showNarrator = true,
    this.showReference = true,
    this.showTashkeel = true,
    this.isBookmarked = false,
    this.isPinned = false,
    this.bookmarkCount = 0,
    this.searchQuery,
    this.isCurrent = false,
    this.arabicFontSize = 22.0,
    this.translationFontSize = 16.0,
  });

  /// Create cache key for this configuration
  String get cacheKey {
    final hash = hashCode.toRadixString(16);
    final hashPart = hash.length >= 8
        ? hash.substring(0, 8)
        : hash.padLeft(8, '0');
    return '$itemId-$hashPart';
  }

  /// Convert to map for cache storage
  Map<String, dynamic> toMap() => {
    'itemId': itemId,
    'showArabic': showArabic,
    'showTranslation': showTranslation,
    'showTransliteration': showTransliteration,
    'showNarrator': showNarrator,
    'showReference': showReference,
    'showTashkeel': showTashkeel,
    'isBookmarked': isBookmarked,
    'isPinned': isPinned,
    'bookmarkCount': bookmarkCount,
    'searchQuery': searchQuery ?? '',
    'isCurrent': isCurrent,
    'arabicFontSize': arabicFontSize,
    'translationFontSize': translationFontSize,
  };

  @override
  int get hashCode => Object.hash(
    itemId,
    showArabic,
    showTranslation,
    showTransliteration,
    showNarrator,
    showReference,
    showTashkeel,
    isBookmarked,
    isPinned,
    bookmarkCount,
    searchQuery,
    isCurrent,
    arabicFontSize,
    translationFontSize,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentCardConfig &&
          itemId == other.itemId &&
          showArabic == other.showArabic &&
          showTranslation == other.showTranslation &&
          showTransliteration == other.showTransliteration &&
          showNarrator == other.showNarrator &&
          showReference == other.showReference &&
          showTashkeel == other.showTashkeel &&
          isBookmarked == other.isBookmarked &&
          isPinned == other.isPinned &&
          bookmarkCount == other.bookmarkCount &&
          searchQuery == other.searchQuery &&
          isCurrent == other.isCurrent &&
          arabicFontSize == other.arabicFontSize &&
          translationFontSize == other.translationFontSize;

  /// Create a copy with modified fields
  ContentCardConfig copyWith({
    int? itemId,
    bool? showArabic,
    bool? showTranslation,
    bool? showTransliteration,
    bool? showNarrator,
    bool? showReference,
    bool? showTashkeel,
    bool? isBookmarked,
    bool? isPinned,
    int? bookmarkCount,
    String? searchQuery,
    bool? isCurrent,
    double? arabicFontSize,
    double? translationFontSize,
  }) {
    return ContentCardConfig(
      itemId: itemId ?? this.itemId,
      showArabic: showArabic ?? this.showArabic,
      showTranslation: showTranslation ?? this.showTranslation,
      showTransliteration: showTransliteration ?? this.showTransliteration,
      showNarrator: showNarrator ?? this.showNarrator,
      showReference: showReference ?? this.showReference,
      showTashkeel: showTashkeel ?? this.showTashkeel,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isPinned: isPinned ?? this.isPinned,
      bookmarkCount: bookmarkCount ?? this.bookmarkCount,
      searchQuery: searchQuery ?? this.searchQuery,
      isCurrent: isCurrent ?? this.isCurrent,
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
      translationFontSize: translationFontSize ?? this.translationFontSize,
    );
  }
}

/// Actions for content cards
/// Encapsulates all action callbacks
class ContentCardActions {
  final VoidCallback? onCopy;
  final VoidCallback? onBookmark;
  final VoidCallback? onShare;
  final VoidCallback? onOptions;
  final VoidCallback? onPlay;

  const ContentCardActions({
    this.onCopy,
    this.onBookmark,
    this.onShare,
    this.onOptions,
    this.onPlay,
  });

  /// Create empty actions (for preloading/caching)
  static ContentCardActions empty() => const ContentCardActions();
}
