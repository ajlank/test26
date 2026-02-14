import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/content_card_theme_provider.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/dua_more_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

class DuaContentCard extends StatelessWidget {
  const DuaContentCard({
    super.key,
    required this.dua,
    required this.arabicFontFamily,
    this.onBookmark,
    this.onSchedule,
    this.onCopyFull,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
  });

  final DuaEntity dua;
  final String arabicFontFamily;
  final VoidCallback? onBookmark;
  final VoidCallback? onSchedule;
  final VoidCallback? onCopyFull;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(twelvePx),
      ),
      padding: const EdgeInsets.fromLTRB(
        twelvePx,
        sixteenPx,
        sixteenPx,
        sixteenPx,
      ),
      child: ContentCard.dua(
        headerTitle: dua.name,
        arabicText: dua.arabicText,
        transliterationText: dua.transliteration,
        translationText: dua.translation,
        referenceText: dua.reference,
        showHeader: true,
        showHeaderTrailing: true,
        showActions: false,
        useSvgMenuIcon: true,
        menuIconSvg: SvgPath.icMenuThreedot,
        onHeaderTrailingPressed: () => _showOptionsBottomSheet(context),
        theme:
            ContentCardThemeProvider.getContentCardDetailsTheme(
              context,
              arabicFontFamily: arabicFontFamily,
            ).copyWith(
              cardPadding: EdgeInsets.zero,
              headerPadding: EdgeInsets.zero,
              contentPadding: EdgeInsets.zero,
              headerTrailingIconSize: 15.0,
            ),
      ),
    );
  }

  void _showOptionsBottomSheet(BuildContext context) {
    FlexiBottomSheet.show(
      context: context,
      title: context.l10n.options,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: DuaMoreBottomsheet(
        onBookmark: onBookmark,
        onSchedule: onSchedule,
        onCopyFull: onCopyFull,
        onCopyTranslation: onCopyTranslation,
        onCopyArabic: onCopyArabic,
        onShareScreenshot: onShareScreenshot,
        onShare: onShare,
        onReport: onReport,
        showCopyArabic: dua.arabicText?.isNotEmpty == true,
      ),
    );
  }
}
