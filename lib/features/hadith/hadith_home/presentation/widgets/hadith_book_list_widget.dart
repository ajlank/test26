import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/shared/utils/hadith_color_utils.dart';
import 'package:one_ummah/shared/components/buttons/download_button/download_button.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';

/// List of available colors for hexagonal category icons
const List<Color> _kHexagonCategoryColors = [
  Color(0xff66BB6A),
  Color(0xffFFB74D),
  Color(0xff4DB6AC),
  Color(0xffF06292),
  Color(0xff4FC3F7),
  Color(0xff9CCC65),
  Color(0xffDCE775),
  Color(0xffFF8A65),
  Color(0xffE57373),
  Color(0xffBA68C8),
  Color(0xff7986CB),
  Color(0xffBCAAA4),
  Color(0xff90A4AE),
];

/// Specialized widget for displaying hadith books with download state handling.
///
/// Shows:
/// - Faded cards (opacity 0.5) for not-downloaded books
/// - Download icon for not-downloaded books
/// - Circular progress during download
/// - Normal display for downloaded books
class HadithBookListWidget extends StatelessWidget {
  final List<CategoryEntity> books;
  final bool requiresDownload;
  final Function(CategoryEntity)? onBookTap;
  final Function(CategoryEntity)? onDownloadTap;
  final Function(CategoryEntity)? onCancelDownload;

  const HadithBookListWidget({
    super.key,
    required this.books,
    required this.requiresDownload,
    this.onBookTap,
    this.onDownloadTap,
    this.onCancelDownload,
  });

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noDataAvailable,
          style: context.textTheme.bodyLarge,
        ),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('hadith_book_list'),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(0, fivePx, 0, oneHundredPx),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: tenPx),
          child: _buildBookItem(context, book, index),
        );
      },
    );
  }

  Widget _buildBookItem(BuildContext context, CategoryEntity book, int index) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    // Determine if this book should show disabled state
    final showDisabled =
        requiresDownload && !book.isDownloaded && !book.isDownloading;

    // Book is tappable if: download not required (Bengali) OR book is downloaded
    final isTappable = !requiresDownload || book.isDownloaded;

    // Content opacity: 0.7 for disabled (less faded), 1.0 for normal
    // Download icon stays at full opacity
    final contentOpacity = showDisabled ? 0.4 : 1.0;

    return ContentListTile(
      padding: padding8,
      leading: Opacity(
        opacity: contentOpacity,
        child: _buildCategoryIcon(book, themeColor, textTheme, index),
      ),
      leadingGap: tenPx,
      title: book.name,
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: FontWeight.w600,
        color: themeColor.textPrimaryColor.withValues(alpha: contentOpacity),
      ),
      subtitle: book.subtitle ?? '',
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodySmallFontSize,
        color: themeColor.subTitleColor.withValues(alpha: contentOpacity),
      ),
      trailingWidget: _buildTrailingWidget(
        context,
        book,
        themeColor,
        textTheme,
      ),
      borderColor: themeColor.primaryColor10,
      margin: paddingH12,
      onTap: isTappable ? () => onBookTap?.call(book) : null,
    );
  }

  Widget _buildTrailingWidget(
    BuildContext context,
    CategoryEntity book,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
    // For Bengali mode or downloaded books: show hadith count
    if (!requiresDownload || book.isDownloaded) {
      return Padding(
        padding: paddingRight10,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              book.duaCount.toLocalizedString(context),
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: context.titleMediumFontSize,
                color: themeColor.textPrimaryColor,
              ),
            ),
            gapH2,
            Text(
              context.l10n.hadithCount,
              style: textTheme.bodySmall?.copyWith(
                fontSize: context.bodySmallFontSize,
                color: themeColor.subTitleColor,
              ),
            ),
          ],
        ),
      );
    }

    // For downloading books: show progress
    if (book.isDownloading) {
      return Padding(
        padding: paddingRight10,
        child: DownloadButton(
          state: DownloadButtonState.downloading,
          downloadProgress: book.downloadProgress * 100,
          onTap: () {},
          onCancel: () => onCancelDownload?.call(book),
          config: DownloadButtonConfig(
            size: fortyPx,
            iconSize: twentyPx,
            progressColor: themeColor.primaryColor,
          ),
        ),
      );
    }

    // For not downloaded books: show download icon (prominent, not faded)
    // Use SizedBox to match DownloadButton size for consistent positioning
    return Padding(
      padding: paddingRight10,
      child: SizedBox(
        width: fortyPx,
        height: fortyPx,
        child: IconButton(
          onPressed: () => onDownloadTap?.call(book),
          padding: EdgeInsets.zero,
          style: IconButton.styleFrom(
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            minimumSize: Size.zero,
            visualDensity: VisualDensity.compact,
          ),
          icon: Icon(
            Icons.download,
            color: themeColor.hadithHexColor,
            size: twentyFourPx,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(
    CategoryEntity book,
    AppThemeColor themeColor,
    TextTheme textTheme,
    int index,
  ) {
    // Use iconText (abvr_code) for language-independent hexagon display
    final String iconText = book.iconText;
    const double size = fortyFourPx;
    final Color fallbackColor =
        _kHexagonCategoryColors[index % _kHexagonCategoryColors.length];
    final Color hexColor = book.colorCode.toColorOrDefault(fallbackColor);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(hexColor, BlendMode.srcATop),
            child: Image.asset(ImagePath.icHex, width: size, height: size),
          ),
          Padding(
            padding: const EdgeInsets.all(fourPx),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                iconText,
                maxLines: 1,
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: size * 0.45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
