import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/shared/components/list_tiles/content_list_tile/content_list_tile.dart';

/// Reusable widget that displays a single Surah card
/// Can be configured to show with or without background/border
class QuranSurahCardWidget extends StatelessWidget {
  final SurahEntity surah;
  final bool showBackground;
  final bool showRevelationIcon;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  /// When true, uses smaller font sizes (for Juz expanded list)
  final bool compact;

  const QuranSurahCardWidget({
    super.key,
    required this.surah,
    this.showBackground = true,
    this.showRevelationIcon = false,
    this.margin,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return ContentListTile(
      leading: _buildSurahNumberIcon(context, surah, themeColor, textTheme),
      leadingGap: tenPx,
      title: QuranUtils.getTranslatedSurahName(
        surahNumber: surah.serial,
        context: context,
      ),
      titleStyle: textTheme.bodyMedium?.copyWith(
        fontSize: context.bodyMediumFontSize - 1,
        fontWeight: FontWeight.w600,
      ),
      subtitleWidget: _buildSurahMetadata(
        context,
        surah,
        themeColor,
        textTheme,
      ),
      trailing: surah.serial.toString().padLeft(3, '0'),
      isTrailingRtl: true,
      titleSectionWidthPercent: 35,
      trailingStyle: textTheme.headlineSmall?.copyWith(
        fontSize: twentySixPx,
        fontWeight: FontWeight.w500,
        fontFamily: FontFamily.surahName,
        color: themeColor.darkTextColor,
      ),
      backgroundColor: showBackground
          ? themeColor.cardBgColor
          : Colors.transparent,
      margin: margin ?? EdgeInsets.zero,
      onTap:
          onTap ??
          () {
            context.navigatorPush(QuranDetailsPage(surah: surah));
          },
    );
  }

  Widget _buildSurahMetadata(
    BuildContext context,
    SurahEntity surah,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
    final TextStyle? metadataStyle = textTheme.bodySmall?.copyWith(
      fontSize: context.bodySmallFontSize - 1,
      fontWeight: FontWeight.w400,
    );

    return Row(
      children: [
        Text(
          '${surah.totalAyah.toLocalizedString(context)} ${context.l10n.ayahs}',
          style: metadataStyle,
        ),
        if (showRevelationIcon) ...[gapW8, _buildRevelationIcon(surah)],
      ],
    );
  }

  Widget _buildRevelationIcon(SurahEntity surah) {
    final String iconPath = surah.type == 'Meccan'
        ? SvgPath.icMakka
        : SvgPath.icMadina;

    return SvgPicture.asset(
      iconPath,
      width: sixteenPx,
      height: sixteenPx,
      fit: BoxFit.contain,
    );
  }

  double _getFontSizeRatio(int serial) {
    if (serial < 10) return 0.29; // 1 digit - বড়
    if (serial < 100) return 0.26; // 2 digits - মাঝারি
    return 0.24; // 3 digits - ছোট
  }

  Widget _buildSurahNumberIcon(
    BuildContext context,
    SurahEntity surah,
    AppThemeColor themeColor,
    TextTheme textTheme,
  ) {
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
          surah.serial.toLocalizedString(context),
          style: textTheme.titleMedium?.copyWith(
            color: AppColor.quranPrimaryColor,
            fontSize: fiftyTwoPx * _getFontSizeRatio(surah.serial),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
