import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/common/option_item_entity.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Bottom sheet for schedule dua item actions
class ScheduleDuaOptionsBottomSheet extends StatelessWidget {
  final String title;

  final VoidCallback? onGoToDuaTap;
  final VoidCallback? onRemoveTap;
  final VoidCallback? onCopyTap;
  final VoidCallback? onShareTap;

  const ScheduleDuaOptionsBottomSheet({
    super.key,
    required this.title,
    this.onGoToDuaTap,
    this.onRemoveTap,
    this.onCopyTap,
    this.onShareTap,
  });

  /// Static factory method to show the bottom sheet.
  static Future<void> show({
    required BuildContext context,
    required String title,
    VoidCallback? onGoToDuaTap,
    VoidCallback? onRemoveTap,
    VoidCallback? onCopyTap,
    VoidCallback? onShareTap,
  }) async {
    await FlexiBottomSheet.show(
      context: context,
      title: title,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      child: ScheduleDuaOptionsBottomSheet(
        title: title,
        onGoToDuaTap: onGoToDuaTap,
        onRemoveTap: onRemoveTap,
        onCopyTap: onCopyTap,
        onShareTap: onShareTap,
      )._buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    final List<OptionItemEntity> optionItems = [
      OptionItemEntity(title: l10n.goToDua, iconPath: SvgPath.icGoto),
      OptionItemEntity(
        title: l10n.removeFromSchedule,
        iconPath: SvgPath.icDeleteOutline,
      ),
      OptionItemEntity(title: l10n.copy, iconPath: SvgPath.icCopy),
      OptionItemEntity(title: l10n.share, iconPath: SvgPath.icShare3),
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

    if (optionTitle == l10n.goToDua) {
      onGoToDuaTap?.call();
    } else if (optionTitle == l10n.removeFromSchedule) {
      onRemoveTap?.call();
    } else if (optionTitle == l10n.copy) {
      onCopyTap?.call();
    } else if (optionTitle == l10n.share) {
      onShareTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }
}
