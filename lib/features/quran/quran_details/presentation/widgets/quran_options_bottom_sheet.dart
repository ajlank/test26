import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/common/option_item_entity.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

class QuranOptionsBottomSheet extends StatelessWidget {
  final String title;

  /// Whether to show the Direct option. Defaults to false.
  final bool showDirectOption;

  /// Whether to show the Play option. Defaults to true.
  final bool showPlayOption;

  /// Whether to show the See Tafseer option. Defaults to true.
  final bool showSeeTafseerOption;

  final VoidCallback? onDirectTap;
  final VoidCallback? onPlayTap;
  final VoidCallback? onSeeTafseerTap;
  final VoidCallback? onBookmarkTap;
  final VoidCallback? onPinTap;
  final VoidCallback? onCopyFullTap;
  final VoidCallback? onCopyTranslationTap;
  final VoidCallback? onCopyArabicTap;
  final VoidCallback? onShareScreenshotTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onReportTap;

  const QuranOptionsBottomSheet({
    super.key,
    required this.title,
    this.showDirectOption = false,
    this.showPlayOption = true,
    this.showSeeTafseerOption = true,
    this.onDirectTap,
    this.onPlayTap,
    this.onSeeTafseerTap,
    this.onBookmarkTap,
    this.onPinTap,
    this.onCopyFullTap,
    this.onCopyTranslationTap,
    this.onCopyArabicTap,
    this.onShareScreenshotTap,
    this.onShareTap,
    this.onReportTap,
  });

  /// Static factory method to show the bottom sheet.
  static Future<void> show({
    required BuildContext context,
    required String title,
    bool showDirectOption = false,
    bool showPlayOption = true,
    bool showSeeTafseerOption = true,
    VoidCallback? onDirectTap,
    VoidCallback? onPlayTap,
    VoidCallback? onSeeTafseerTap,
    VoidCallback? onBookmarkTap,
    VoidCallback? onPinTap,
    VoidCallback? onCopyFullTap,
    VoidCallback? onCopyTranslationTap,
    VoidCallback? onCopyArabicTap,
    VoidCallback? onShareScreenshotTap,
    VoidCallback? onShareTap,
    VoidCallback? onReportTap,
  }) async {
    await FlexiBottomSheet.show(
      context: context,
      title: title,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: QuranOptionsBottomSheet(
        title: title,
        showDirectOption: showDirectOption,
        showPlayOption: showPlayOption,
        showSeeTafseerOption: showSeeTafseerOption,
        onDirectTap: onDirectTap,
        onPlayTap: onPlayTap,
        onSeeTafseerTap: onSeeTafseerTap,
        onBookmarkTap: onBookmarkTap,
        onPinTap: onPinTap,
        onCopyFullTap: onCopyFullTap,
        onCopyTranslationTap: onCopyTranslationTap,
        onCopyArabicTap: onCopyArabicTap,
        onShareScreenshotTap: onShareScreenshotTap,
        onShareTap: onShareTap,
        onReportTap: onReportTap,
      )._buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    final List<OptionItemEntity> optionItems = [
      // Quran-specific options at the top
      if (showDirectOption)
        OptionItemEntity(title: l10n.goToAyah, iconPath: SvgPath.icGoto),
      if (showPlayOption)
        OptionItemEntity(title: l10n.playThisAyah, iconPath: SvgPath.icPlay),
      if (showSeeTafseerOption)
        OptionItemEntity(title: l10n.seeTafseer, iconPath: SvgPath.icBook3),
      // Standard options in unified order
      OptionItemEntity(
        title: l10n.bookmark,
        iconPath: SvgPath.icBookmarkOutline,
      ),
      OptionItemEntity(title: l10n.addPin, iconPath: SvgPath.icOutlinePin),
      OptionItemEntity(title: l10n.copyFull, iconPath: SvgPath.icCopy),
      OptionItemEntity(title: l10n.copyTranslation, iconPath: SvgPath.icCopy),
      OptionItemEntity(title: l10n.copyArabic, iconPath: SvgPath.icCopy),
      OptionItemEntity(
        title: l10n.shareScreenshot,
        iconPath: SvgPath.icScreenshot,
      ),
      OptionItemEntity(title: l10n.share, iconPath: SvgPath.icShare3),
      OptionItemEntity(title: l10n.report, iconPath: SvgPath.icReport),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: optionItems.length,
          separatorBuilder: (context, index) => const SizedBox.shrink(),
          itemBuilder: (context, index) {
            final OptionItemEntity optionItem = optionItems[index];
            return ActionListTile.svg(
              title: optionItem.title,
              iconPath: optionItem.iconPath,
              theme: ActionListTileTheme(
                iconSize: 20,
                iconColor: Theme.of(context).primaryColor,
                textStyle: textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.labelSmallFontSize,
                ),
              ),
              onTap: () => _handleOptionTap(context, optionItem.title),
            );
          },
        ),
        gapH18,
      ],
    );
  }

  void _handleOptionTap(BuildContext context, String optionTitle) {
    final l10n = context.l10n;
    context.navigatorPop();

    if (optionTitle == l10n.goToAyah) {
      onDirectTap?.call();
    } else if (optionTitle == l10n.playThisAyah) {
      onPlayTap?.call();
    } else if (optionTitle == l10n.seeTafseer) {
      onSeeTafseerTap?.call();
    } else if (optionTitle == l10n.bookmark) {
      onBookmarkTap?.call();
    } else if (optionTitle == l10n.addPin) {
      onPinTap?.call();
    } else if (optionTitle == l10n.copyFull) {
      onCopyFullTap?.call();
    } else if (optionTitle == l10n.copyTranslation) {
      onCopyTranslationTap?.call();
    } else if (optionTitle == l10n.copyArabic) {
      onCopyArabicTap?.call();
    } else if (optionTitle == l10n.shareScreenshot) {
      onShareScreenshotTap?.call();
    } else if (optionTitle == l10n.share) {
      onShareTap?.call();
    } else if (optionTitle == l10n.report) {
      onReportTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }
}
