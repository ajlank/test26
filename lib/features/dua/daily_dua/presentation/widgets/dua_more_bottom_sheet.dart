import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';

class DuaMoreBottomsheet extends StatelessWidget {
  const DuaMoreBottomsheet({
    super.key,
    this.onBookmark,
    this.onSchedule,
    this.onCopyFull,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
    this.showSchedule = true,
    this.showCopyArabic = true,
  });

  final VoidCallback? onBookmark;
  final VoidCallback? onSchedule;
  final VoidCallback? onCopyFull;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;

  /// Whether to show the Schedule option. Defaults to true.
  /// Set to false for Ruqyah which doesn't have schedule feature.
  final bool showSchedule;

  /// Whether to show the Copy Arabic option. Defaults to true.
  /// Set to false when the dua doesn't have Arabic text.
  final bool showCopyArabic;

  @override
  Widget build(BuildContext context) {
    return _OptionsListView(
      onBookmark: onBookmark,
      onSchedule: onSchedule,
      onCopyFull: onCopyFull,
      onCopyTranslation: onCopyTranslation,
      onCopyArabic: onCopyArabic,
      onShareScreenshot: onShareScreenshot,
      onShare: onShare,
      onReport: onReport,
      showSchedule: showSchedule,
      showCopyArabic: showCopyArabic,
    );
  }
}

class _OptionsListView extends StatelessWidget {
  const _OptionsListView({
    this.onBookmark,
    this.onSchedule,
    this.onCopyFull,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
    this.showSchedule = true,
    this.showCopyArabic = true,
  });

  final VoidCallback? onBookmark;
  final VoidCallback? onSchedule;
  final VoidCallback? onCopyFull;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;
  final bool showSchedule;
  final bool showCopyArabic;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final List<_OptionItem> options = [
      _OptionItem(
        title: l10n.bookmark,
        iconPath: SvgPath.icBookmarkOutline,
        onTap: onBookmark,
      ),
      if (showSchedule)
        _OptionItem(
          title: l10n.schedule,
          iconPath: SvgPath.icClock2,
          onTap: onSchedule,
          iconColor: Theme.of(context).primaryColor,
        ),
      _OptionItem(
        title: l10n.copyFull,
        iconPath: SvgPath.icCopy,
        onTap: onCopyFull,
      ),
      _OptionItem(
        title: l10n.copyTranslation,
        iconPath: SvgPath.icCopy,
        onTap: onCopyTranslation,
      ),
      if (showCopyArabic)
        _OptionItem(
          title: l10n.copyArabic,
          iconPath: SvgPath.icCopy,
          onTap: onCopyArabic,
        ),
      _OptionItem(
        title: l10n.shareScreenshot,
        iconPath: SvgPath.icScreenshot,
        onTap: onShareScreenshot,
      ),
      _OptionItem(
        title: l10n.share,
        iconPath: SvgPath.icShare3,
        onTap: onShare,
      ),
      _OptionItem(
        title: l10n.report,
        iconPath: SvgPath.icReport,
        onTap: onReport,
      ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: options.length,
          separatorBuilder: (context, index) => const SizedBox.shrink(),
          itemBuilder: (context, index) {
            final _OptionItem option = options[index];
            final TextTheme itemTextTheme = Theme.of(context).textTheme;

            return ActionListTile.svg(
              title: option.title,
              iconPath: option.iconPath,
              theme: ActionListTileTheme(
                iconSize: 20,
                iconColor: option.iconColor ?? Theme.of(context).primaryColor,
                textStyle: itemTextTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.labelSmallFontSize,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                option.onTap?.call();
              },
            );
          },
        ),
        gapH18,
      ],
    );
  }
}

/// Private helper class for option items.
class _OptionItem {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;
  final Color? iconColor;

  const _OptionItem({
    required this.title,
    required this.iconPath,
    this.onTap,
    this.iconColor,
  });
}
