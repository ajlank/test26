import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';

class HadithMoreBottomsheet extends StatelessWidget {
  const HadithMoreBottomsheet({
    super.key,
    this.onBookmark,
    this.onAddPin,
    this.onCopyFullHadith,
    this.onCopyTranslation,
    this.onCopyArabic,
    this.onShareScreenshot,
    this.onShare,
    this.onReport,
  });

  final VoidCallback? onBookmark;
  final VoidCallback? onAddPin;
  final VoidCallback? onCopyFullHadith;
  final VoidCallback? onCopyTranslation;
  final VoidCallback? onCopyArabic;
  final VoidCallback? onShareScreenshot;
  final VoidCallback? onShare;
  final VoidCallback? onReport;

  Widget buildContent(BuildContext context) {
    final l10n = context.l10n;

    final List<_OptionItem> options = [
      _OptionItem(
        title: l10n.bookmark,
        iconPath: SvgPath.icBookmarkOutline,
        onTap: onBookmark,
      ),
      _OptionItem(
        title: l10n.addPin,
        iconPath: SvgPath.icOutlinePin,
        onTap: onAddPin,
      ),
      _OptionItem(
        title: l10n.copyFull,
        iconPath: SvgPath.icCopy,
        onTap: onCopyFullHadith,
      ),
      _OptionItem(
        title: l10n.copyTranslation,
        iconPath: SvgPath.icCopy,
        onTap: onCopyTranslation,
      ),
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
                iconColor: Theme.of(context).primaryColor,
                textStyle:
                    itemTextTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ) ??
                    TextStyle(
                      fontSize: context.labelSmallFontSize,
                      fontWeight: FontWeight.w600,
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

  @override
  Widget build(BuildContext context) {
    return buildContent(context);
  }
}

/// Private helper class for option items.
class _OptionItem {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  const _OptionItem({required this.title, required this.iconPath, this.onTap});
}
