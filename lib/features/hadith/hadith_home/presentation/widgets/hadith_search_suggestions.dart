import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// A widget that displays search suggestions below the search input field.
///
/// Shows:
/// - Recent searches section (history icon)
/// - Suggested completions section (search icon)
/// - Quick select on tap triggers the search callback
///
/// Uses Container with BoxDecoration for dropdown appearance.
/// Shows up to 5 items total.
class HadithSearchSuggestionsWidget extends StatelessWidget {
  const HadithSearchSuggestionsWidget({
    super.key,
    required this.recentSearches,
    required this.suggestions,
    required this.onSuggestionTap,
    this.onClearHistory,
    this.searchQuery = '',
  });

  /// List of recent search queries from history
  final List<String> recentSearches;

  /// List of suggested completions based on current input
  final List<String> suggestions;

  /// Callback when a suggestion is tapped
  final void Function(String query) onSuggestionTap;

  /// Callback when clear history is tapped (optional)
  final VoidCallback? onClearHistory;

  /// Current search query for highlighting
  final String searchQuery;

  /// Maximum number of items to show
  static const int _maxItems = 5;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    // Combine suggestions and recent searches, limiting to max items
    final List<_SuggestionItem> items = [];

    // If there's a search query, prioritize suggestions
    if (searchQuery.isNotEmpty) {
      // Add suggestions first
      for (final suggestion in suggestions) {
        if (items.length >= _maxItems) break;
        items.add(_SuggestionItem(query: suggestion, isRecent: false));
      }

      // Fill remaining slots with recent searches that aren't already in suggestions
      for (final recent in recentSearches) {
        if (items.length >= _maxItems) break;
        if (!items.any((item) => item.query == recent)) {
          items.add(_SuggestionItem(query: recent, isRecent: true));
        }
      }
    } else {
      // No search query - show only recent searches
      for (final recent in recentSearches) {
        if (items.length >= _maxItems) break;
        items.add(_SuggestionItem(query: recent, isRecent: true));
      }
    }

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardColor,
        borderRadius: radius12,
        border: Border.all(color: themeColor.primaryColor10, width: onePx),
        boxShadow: [
          BoxShadow(
            color: themeColor.cardShadowColor,
            blurRadius: eightPx,
            spreadRadius: onePx,
            offset: const Offset(0, fourPx),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with clear history button (only for recent searches)
          if (recentSearches.isNotEmpty &&
              searchQuery.isEmpty &&
              onClearHistory != null)
            _buildHeader(context, themeColor),

          // Suggestion items
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return _buildSuggestionItem(
              context,
              themeColor,
              item,
              isLast: index == items.length - 1,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppThemeColor themeColor) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: eightPx),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Recent Searches',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: themeColor.textSecondaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          GestureDetector(
            onTap: onClearHistory,
            child: Text(
              'Clear',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: themeColor.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionItem(
    BuildContext context,
    AppThemeColor themeColor,
    _SuggestionItem item, {
    required bool isLast,
  }) {
    return GestureDetector(
      onTap: () => onSuggestionTap(item.query),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: tenPx),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(
                    color: themeColor.primaryColor10,
                    width: onePx,
                  ),
                ),
        ),
        child: Row(
          children: [
            // Icon - history or search
            SizedBox(
              width: twentyFourPx,
              height: twentyFourPx,
              child: SvgImage(
                item.isRecent ? SvgPath.icClock : SvgPath.icSearch,
                width: eighteenPx,
                height: eighteenPx,
                color: themeColor.textSecondaryColor,
              ),
            ),
            gapW12,
            // Query text with optional highlighting
            Expanded(
              child: _buildHighlightedText(context, themeColor, item.query),
            ),
            // Arrow icon for navigation hint
            Icon(
              Icons.north_west,
              size: sixteenPx,
              color: themeColor.textSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(
    BuildContext context,
    AppThemeColor themeColor,
    String text,
  ) {
    if (searchQuery.isEmpty) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: themeColor.textPrimaryColor),
      );
    }

    // Highlight the matching part of the text
    final lowerText = text.toLowerCase();
    final lowerQuery = searchQuery.toLowerCase();
    final matchIndex = lowerText.indexOf(lowerQuery);

    if (matchIndex == -1) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: themeColor.textPrimaryColor),
      );
    }

    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: themeColor.textPrimaryColor),
        children: [
          // Text before match
          if (matchIndex > 0) TextSpan(text: text.substring(0, matchIndex)),
          // Matched text (highlighted)
          TextSpan(
            text: text.substring(matchIndex, matchIndex + searchQuery.length),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: themeColor.primaryColor,
            ),
          ),
          // Text after match
          if (matchIndex + searchQuery.length < text.length)
            TextSpan(text: text.substring(matchIndex + searchQuery.length)),
        ],
      ),
    );
  }
}

/// Internal model for suggestion items
class _SuggestionItem {
  final String query;
  final bool isRecent;

  const _SuggestionItem({required this.query, required this.isRecent});
}
