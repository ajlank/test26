import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';

/// Set to true to show Arabic text in Hizb list items
const bool _showArabicText = false;

class QuranHizbListWidget extends StatelessWidget {
  const QuranHizbListWidget({
    super.key,
    required this.hizbs,
    this.onReturnFromDetails,
    this.showLastRead = false,
  });

  final List<HizbEntity> hizbs;
  final VoidCallback? onReturnFromDetails;
  final bool showLastRead;

  static const double _itemHeight = 106.0;

  @override
  Widget build(BuildContext context) {
    if (hizbs.isEmpty) {
      return Center(
        child: Text('No hizbs available', style: context.textTheme.bodyMedium),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('quran_hizb_list'),
      padding: EdgeInsets.fromLTRB(
        twelvePx,
        fivePx,
        twelvePx,
        showLastRead ? oneHundredFortyPx : oneHundredPx,
      ),
      itemCount: hizbs.length,
      itemExtent: _itemHeight,
      cacheExtent: _itemHeight * 5,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      itemBuilder: (context, index) {
        return RepaintBoundary(
          child: Padding(
            padding: const EdgeInsets.only(bottom: tenPx),
            child: _HizbListItem(
              hizb: hizbs[index],
              onReturnFromDetails: onReturnFromDetails,
            ),
          ),
        );
      },
    );
  }
}

class _HizbListItem extends StatelessWidget {
  const _HizbListItem({required this.hizb, this.onReturnFromDetails});

  final HizbEntity hizb;
  final VoidCallback? onReturnFromDetails;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    final String localizedRange =
        '${hizb.startSurahId.toLocalizedString(context)}:${hizb.startAyahId.toLocalizedString(context)} - ${hizb.endSurahId.toLocalizedString(context)}:${hizb.endAyahId.toLocalizedString(context)}';

    return ContentListTile(
      leading: _HizbIdentifierIcon(hizbQuarter: hizb.hizbQuarter),
      leadingGap: tenPx,
      title: QuranUtils.getTranslatedSurahName(
        surahNumber: hizb.startSurahId,
        context: context,
      ),
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: FontWeight.w600,
        color: themeColor.titleColor,
      ),
      subtitle: localizedRange,
      subtitleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodySmallFontSize,
        fontWeight: FontWeight.w400,
        color: themeColor.textSecondaryColor,
      ),
      titleSectionWidthPercent: 35,
      trailing: _showArabicText ? hizb.arabicInitial : null,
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
          .navigatorPush(QuranDetailsPage(hizb: hizb))
          .then((_) => onReturnFromDetails?.call()),
    );
  }
}

class _HizbIdentifierIcon extends StatelessWidget {
  const _HizbIdentifierIcon({required this.hizbQuarter});

  final String hizbQuarter;

  double _getFontSizeRatio() {
    final length = hizbQuarter.length;
    if (length <= 1) return 0.29; // 1 character - বড়
    if (length <= 2) return 0.26; // 2 characters - মাঝারি
    return 0.24; // 3+ characters - ছোট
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
            hizbQuarter.toLocalizedNumber(context),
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
