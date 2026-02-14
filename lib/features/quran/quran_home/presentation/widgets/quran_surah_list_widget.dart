import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';

class QuranSurahListWidget extends StatelessWidget {
  const QuranSurahListWidget({
    super.key,
    required this.surahs,
    this.onReturnFromDetails,
    this.showLastRead = false,
  });

  final List<SurahEntity> surahs;
  final VoidCallback? onReturnFromDetails;
  final bool showLastRead;

  static const double _itemHeight = 106.0;

  @override
  Widget build(BuildContext context) {
    if (surahs.isEmpty) {
      return Center(
        child: Text('No surahs available', style: context.textTheme.bodyMedium),
      );
    }

    return ListView.builder(
      key: const PageStorageKey('quran_surah_list'),
      padding: EdgeInsets.fromLTRB(
        twelvePx,
        fivePx,
        twelvePx,
        showLastRead ? oneHundredFortyPx : oneHundredPx,
      ),
      itemCount: surahs.length,
      itemExtent: _itemHeight,
      cacheExtent: _itemHeight * 5,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      itemBuilder: (context, index) {
        return RepaintBoundary(
          child: Padding(
            padding: const EdgeInsets.only(bottom: tenPx),
            child: _SurahListItem(
              surah: surahs[index],
              onReturnFromDetails: onReturnFromDetails,
            ),
          ),
        );
      },
    );
  }
}

class _SurahListItem extends StatelessWidget {
  const _SurahListItem({required this.surah, this.onReturnFromDetails});

  final SurahEntity surah;
  final VoidCallback? onReturnFromDetails;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;

    return ContentListTile(
      leading: _SurahNumberIcon(serial: surah.serial),
      leadingGap: tenPx,
      title: QuranUtils.getTranslatedSurahName(
        surahNumber: surah.serial,
        context: context,
      ),
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize,
        fontWeight: FontWeight.w600,
      ),
      subtitleWidget: _SurahMetadata(surah: surah),
      trailing: surah.serial.toString().padLeft(3, '0'),
      isTrailingRtl: true,
      titleSectionWidthPercent: 35,
      trailingStyle: textTheme.headlineSmall?.copyWith(
        fontSize: twentySixPx,
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.surahName,
        color: themeColor.darkTextColor,
      ),
      onTap: () => context
          .navigatorPush(QuranDetailsPage(surah: surah))
          .then((_) => onReturnFromDetails?.call()),
    );
  }
}

class _SurahMetadata extends StatelessWidget {
  const _SurahMetadata({required this.surah});

  final SurahEntity surah;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = context.textTheme;
    final metadataStyle = textTheme.bodyMedium?.copyWith(
      fontSize: context.bodySmallFontSize,
      fontWeight: FontWeight.w400,
      color: themeColor.textSecondaryColor,
    );

    return Text(
      '${surah.totalAyah.toLocalizedString(context)} ${context.l10n.ayahs}',
      style: metadataStyle,
    );
  }
}

class _SurahNumberIcon extends StatelessWidget {
  const _SurahNumberIcon({required this.serial});

  final int serial;

  double _getFontSizeRatio() {
    if (serial < 10) return 0.29; // 1 digit - বড়
    if (serial < 100) return 0.26; // 2 digits - মাঝারি
    return 0.24; // 3 digits - ছোট
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        SvgPicture.asset(
          SvgPath.imgQuranNumbBg,
          width: fiftyTwoPx,
          height: fiftyTwoPx,
          fit: BoxFit.contain,
        ),
        Text(
          serial.toLocalizedString(context),
          style: textTheme.titleMedium?.copyWith(
            color: AppColor.quranPrimaryColor,
            fontSize: fiftyTwoPx * _getFontSizeRatio(),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
