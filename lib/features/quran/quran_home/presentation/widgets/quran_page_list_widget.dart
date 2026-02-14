import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';

/// Set to true to show Arabic text in Page list items
const bool _showArabicText = false;

class QuranPageListWidget extends StatelessWidget {
  const QuranPageListWidget({
    super.key,
    required this.pages,
    this.onReturnFromDetails,
    this.showLastRead = false,
  });

  final List<PageEntity> pages;
  final VoidCallback? onReturnFromDetails;
  final bool showLastRead;

  static const double _itemHeight = 106.0;

  @override
  Widget build(BuildContext context) {
    if (pages.isEmpty) {
      return Center(
        child: Text('No pages available', style: context.textTheme.bodyMedium),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('quran_page_list'),
      padding: EdgeInsets.fromLTRB(
        twelvePx,
        fivePx,
        twelvePx ,
        showLastRead ? oneHundredFortyPx : oneHundredPx,
      ),
      itemCount: pages.length,
      itemExtent: _itemHeight,
      cacheExtent: _itemHeight * 5,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      itemBuilder: (context, index) {
        return RepaintBoundary(
          child: Padding(
            padding: const EdgeInsets.only(bottom: tenPx),
            child: _PageListItem(
              page: pages[index],
              onReturnFromDetails: onReturnFromDetails,
            ),
          ),
        );
      },
    );
  }
}

class _PageListItem extends StatelessWidget {
  const _PageListItem({required this.page, this.onReturnFromDetails});

  final PageEntity page;
  final VoidCallback? onReturnFromDetails;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return ContentListTile(
      leading: _PageNumberIcon(pageNumber: page.pageNumber),
      leadingGap: tenPx,
      title:
          '${context.l10n.page} ${page.pageNumber.toLocalizedString(context)}',
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: FontWeight.w600,
        color: themeColor.titleColor,
      ),
      subtitle: QuranUtils.getTranslatedSurahName(
        surahNumber: page.startSurahNo,
        context: context,
      ),
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodySmallFontSize,
        fontWeight: FontWeight.w400,
        color: themeColor.textSecondaryColor,
      ),
      titleSectionWidthPercent: 35,
      trailing: _showArabicText ? page.arabicInitial : null,
      isTrailingRtl: _showArabicText,
      trailingStyle: _showArabicText
          ? textTheme.bodyLarge?.copyWith(
              fontSize: eighteenPx,
              fontFamily: FontFamily.amiriQuran,
              color: themeColor.darkTextColor,
              height: 1.8,
            )
          : null,
      onTap: () => context
          .navigatorPush(QuranDetailsPage(page: page))
          .then((_) => onReturnFromDetails?.call()),
    );
  }
}

class _PageNumberIcon extends StatelessWidget {
  const _PageNumberIcon({required this.pageNumber});

  final int pageNumber;

  double _getFontSizeRatio() {
    if (pageNumber < 10) return 0.29; // 1 digit - বড়
    if (pageNumber < 100) return 0.26; // 2 digits - মাঝারি
    return 0.24; // 3 digits - ছোট
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: fiftyTwoPx,
      height: fiftyTwoPx,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ColorFiltered(
            colorFilter: const ColorFilter.mode(
              AppColor.quranPrimaryColor,
              BlendMode.srcATop,
            ),
            child: Image.asset(
              ImagePath.icHex,
              width: fortyFivePx,
              height: fortyFivePx,
            ),
          ),
          Text(
            pageNumber.toLocalizedString(context),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontSize: fiftyTwoPx * _getFontSizeRatio(),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
