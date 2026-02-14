import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/search/domain/entities/recent_search_entity.dart';
import 'package:one_ummah/features/quran/search/domain/entities/search_enums.dart';

/// A chip widget that displays a recent search query.
///
/// Shows the search query text with an icon based on the search category,
/// and optionally a delete button to remove the search from history.
class RecentSearchChip extends StatelessWidget {
  /// The recent search entity to display
  final RecentSearchEntity recentSearch;

  /// Callback when the chip is tapped to re-execute the search
  final VoidCallback onTap;

  /// Optional callback when the delete button is tapped
  final VoidCallback? onDelete;

  const RecentSearchChip({
    super.key,
    required this.recentSearch,
    required this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius20,
        child: Container(
          padding: EdgeInsets.only(
            left: twelvePx,
            right: onDelete != null ? fourPx : twelvePx,
            top: eightPx,
            bottom: eightPx,
          ),
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: radius20,
            border: Border.all(
              color: themeColor.borderColor.withValues(alpha: 0.5),
              width: onePx,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Category icon
              Icon(
                _getCategoryIcon(),
                size: sixteenPx,
                color: themeColor.primaryColor,
              ),
              gapW6,

              // Query text
              Flexible(
                child: Text(
                  recentSearch.query,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: thirteenPx,
                    color: themeColor.textPrimaryColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // Delete button (optional)
              if (onDelete != null) ...[
                gapW4,
                _buildDeleteButton(context, themeColor),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context, dynamic themeColor) {
    return InkWell(
      onTap: onDelete,
      borderRadius: radius50,
      child: Padding(
        padding: padding4,
        child: Icon(
          Icons.close,
          size: sixteenPx,
          color: themeColor.textSecondaryColor,
        ),
      ),
    );
  }

  IconData _getCategoryIcon() {
    switch (recentSearch.searchCategory) {
      case SearchCategory.translation:
        return Icons.translate;
      case SearchCategory.arabic:
        return Icons.menu_book;
      case SearchCategory.tafsir:
        return Icons.auto_stories;
    }
  }
}
