import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/bookmark_item_entity.dart';

/// Card widget for displaying a bookmark item
class BookmarkItemCard extends StatelessWidget {
  const BookmarkItemCard({
    super.key,
    required this.bookmark,
    required this.surahName,
    this.onTap,
    this.onDeleteTap,
  });

  /// The bookmark item to display
  final BookmarkItemEntity bookmark;

  /// Name of the surah
  final String surahName;

  /// Callback when card is tapped
  final VoidCallback? onTap;

  /// Callback when delete button is tapped
  final VoidCallback? onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: tenPx),
        padding: padding12,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(color: themeColor.primaryColor10),
        ),
        child: Row(
          children: [
            // Colored bookmark icon
            Container(
              width: fiftyPx,
              height: fiftyPx,
              padding: padding10,
              decoration: BoxDecoration(
                color: bookmark.folderColor.withValues(alpha: 0.1),
                borderRadius: radius10,
              ),
              child: SvgPicture.asset(
                SvgPath.icBookmarkFill,
                colorFilter: ColorFilter.mode(
                  bookmark.folderColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            gapW12,
            // Surah name + ayah info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    surahName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                  gapH4,
                  Text(
                    '${context.l10n.surah} ${bookmark.surahNumber.toLocalizedString(context)} - ${context.l10n.ayah} ${bookmark.ayahNumber.toLocalizedString(context)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            // Delete button
            InkWell(
              onTap: onDeleteTap,
              borderRadius: radius10,
              child: Padding(
                padding: padding8,
                child: SvgPicture.asset(
                  SvgPath.icDeleteOutline,
                  width: twentyPx,
                  height: twentyPx,
                  colorFilter: ColorFilter.mode(
                    themeColor.textSecondaryColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
