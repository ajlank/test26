import 'package:flutter/material.dart';

import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Result enum for schedule plan options
enum SchedulePlanOptionResult { edit, delete }

/// Bottom sheet for Schedule plan options (Edit, Delete)
class SchedulePlanOptionsBottomSheet {
  SchedulePlanOptionsBottomSheet._();

  /// Show schedule plan options bottom sheet
  static Future<SchedulePlanOptionResult?> show({
    required BuildContext context,
  }) {
    final l10n = context.l10n;
    final colors = context.colors;

    return FlexiBottomSheet.show<SchedulePlanOptionResult>(
      context: context,
      title: l10n.otherOptions,
      backgroundColor: colors.cardBgColor,
      useDynamicHeight: true,
      children: [
        gapH10,
        ActionListTile.svg(
          title: l10n.editSchedule,
          iconPath: SvgPath.icEdit2,
          onTap: () => Navigator.pop(context, SchedulePlanOptionResult.edit),
          theme: ActionListTileTheme(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: context.labelSmallFontSize,
            ),
          ),
        ),
        ActionListTile.svg(
          title: l10n.delete,
          iconPath: SvgPath.icDeleteOutline,
          onTap: () => Navigator.pop(context, SchedulePlanOptionResult.delete),
          theme: ActionListTileTheme(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            iconColor: colors.primaryColor,
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: context.labelSmallFontSize,
            ),
          ),
        ),
        gapH18,
      ],
    );
  }
}
