import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/common/option_item_entity.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Bottom sheet for hadith bookmark item actions
class HadithBookmarkItemOptionsBottomSheet extends StatelessWidget {
  final String title;

  final VoidCallback? onGoToHadithTap;
  final VoidCallback? onRemoveTap;
  final VoidCallback? onCopyTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onReportTap;

  const HadithBookmarkItemOptionsBottomSheet({
    super.key,
    required this.title,
    this.onGoToHadithTap,
    this.onRemoveTap,
    this.onCopyTap,
    this.onShareTap,
    this.onReportTap,
  });

  /// Static factory method to show the bottom sheet.
  static Future<void> show({
    required BuildContext context,
    required String title,
    VoidCallback? onGoToHadithTap,
    VoidCallback? onRemoveTap,
    VoidCallback? onCopyTap,
    VoidCallback? onShareTap,
    VoidCallback? onReportTap,
  }) async {
    await FlexiBottomSheet.show(
      context: context,
      title: title,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: HadithBookmarkItemOptionsBottomSheet(
        title: title,
        onGoToHadithTap: onGoToHadithTap,
        onRemoveTap: onRemoveTap,
        onCopyTap: onCopyTap,
        onShareTap: onShareTap,
        onReportTap: onReportTap,
      )._buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    final List<OptionItemEntity> optionItems = [
      const OptionItemEntity(title: 'Go to Hadith', iconPath: SvgPath.icGoto),
      const OptionItemEntity(
        title: 'Remove',
        iconPath: SvgPath.icDeleteOutline,
      ),
      const OptionItemEntity(title: 'Copy', iconPath: SvgPath.icCopy),
      const OptionItemEntity(title: 'Share', iconPath: SvgPath.icShare3),
      const OptionItemEntity(title: 'Report', iconPath: SvgPath.icReport),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: optionItems.length,
          separatorBuilder: (context, index) => const SizedBox.shrink(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final OptionItemEntity optionItem = optionItems[index];
            return ActionListTile.svg(
              title: optionItem.title,
              iconPath: optionItem.iconPath,
              theme: ActionListTileTheme(
                iconSize: 19,
                iconColor: Theme.of(context).primaryColor,
                textStyle:
                    textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ) ??
                    TextStyle(fontSize: context.labelSmallFontSize, fontWeight: FontWeight.w600),
              ),
              onTap: () => _handleOptionTap(context, index),
            );
          },
        ),
        gapH18,
      ],
    );
  }

  void _handleOptionTap(BuildContext context, int index) {
    context.navigatorPop();

    switch (index) {
      case 0:
        onGoToHadithTap?.call();
        break;
      case 1:
        onRemoveTap?.call();
        break;
      case 2:
        onCopyTap?.call();
        break;
      case 3:
        onShareTap?.call();
        break;
      case 4:
        onReportTap?.call();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }
}
