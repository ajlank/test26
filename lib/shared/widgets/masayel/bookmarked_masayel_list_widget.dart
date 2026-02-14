import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/bookmarked_masayel_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';

/// Widget for displaying bookmarked Masayel subjects
class BookmarkedMasayelListWidget extends StatelessWidget {
  final List<BookmarkedMasayelEntity> bookmarkedMasayel;
  final Function(BookmarkedMasayelEntity)? onBookmarkTap;

  const BookmarkedMasayelListWidget({
    super.key,
    required this.bookmarkedMasayel,
    this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    if (bookmarkedMasayel.isEmpty) {
      return CustomScrollView(
        slivers: [
          SliverFillRemaining(
            child: Center(
              child: Text(
                context.l10n.noDataAvailable,
                style: context.textTheme.bodyLarge,
              ),
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: paddingH12,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final int actualIndex = index ~/ 2;

              if (index.isEven) {
                if (actualIndex >= bookmarkedMasayel.length) {
                  return null;
                }
                final BookmarkedMasayelEntity bookmarkItem =
                    bookmarkedMasayel[actualIndex];
                return _buildBookmarkTile(context, bookmarkItem);
              } else {
                if (actualIndex >= bookmarkedMasayel.length - 1) {
                  return null;
                }
                return gapH10;
              }
            }, childCount: bookmarkedMasayel.length * 2 - 1),
          ),
        ),
        const SliverToBoxAdapter(child: gapH100),
      ],
    );
  }

  Widget _buildBookmarkTile(
    BuildContext context,
    BookmarkedMasayelEntity bookmarkItem,
  ) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return ActionListTile.svg(
      title: bookmarkItem.subjectName,
      subtitle: '${bookmarkItem.bookmarkedCount}',
      iconPath: SvgPath.icBookmarkWithBg,
      applyIconColor: false,
      onTap: () => _handleBookmarkTap(context, bookmarkItem),
      theme: ActionListTileTheme(
        backgroundColor: themeColor.cardBgColor,
        textStyle:
            textTheme.bodyMedium?.copyWith(
              color: themeColor.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ) ??
            const TextStyle(fontSize: fourteenPx, fontWeight: FontWeight.w600),
        iconColor: themeColor.primaryColor,
        borderRadius: radius12,
        iconSize: thirtyTwoPx,
      ),
    );
  }

  void _handleBookmarkTap(
    BuildContext context,
    BookmarkedMasayelEntity bookmark,
  ) {
    if (onBookmarkTap != null) {
      onBookmarkTap!(bookmark);
    } else {
      // Default behavior - show toast (debug only)
      showMessage(message: 'Tapped on ${bookmark.subjectName}');
    }
  }
}
