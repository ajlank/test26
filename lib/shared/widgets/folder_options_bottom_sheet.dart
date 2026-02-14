import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Result enum for folder options
enum FolderOptionResult { edit, delete }

/// Bottom sheet for folder options (Edit, Delete)
///
/// This is a shared widget used across Dua, Hadith, and Quran features
/// to display folder/pin options with edit and delete actions.
class FolderOptionsBottomSheet {
  FolderOptionsBottomSheet._();

  /// Show folder options bottom sheet
  static Future<FolderOptionResult?> show({required BuildContext context}) {
    final l10n = context.l10n;
    return FlexiBottomSheet.show<FolderOptionResult>(
      context: context,
      title: l10n.otherOptions,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      children: [
        gapH10,
        ActionListTile.svg(
          title: l10n.edit,
          iconPath: SvgPath.icEdit2,
          onTap: () => Navigator.pop(context, FolderOptionResult.edit),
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
          onTap: () => Navigator.pop(context, FolderOptionResult.delete),
          theme: ActionListTileTheme(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: eightPx,
            ),
            iconColor: context.colors.primaryColor,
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
