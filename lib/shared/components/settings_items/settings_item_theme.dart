import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/models/action_list_tile_theme.dart';

/// Shared theme constants for settings items
/// Used across Settings Page cards and Dynamic Settings Drawer
class SettingsItemTheme {
  SettingsItemTheme._();

  /// Common theme for all switch tiles (with adaptive font size)
  static ActionListTileTheme switchThemeOf(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ActionListTileTheme(
      padding: EdgeInsets.zero,
      enableRipple: false,
      textStyle: textTheme.bodyMedium!.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: context.bodyMediumFontSize,
      ),
    );
  }

  /// Common theme for all switch tiles (fallback without context)
  static const ActionListTileTheme switchTheme = ActionListTileTheme(
    padding: EdgeInsets.zero,
    containerHeight: 20.0,
    enableRipple: false,
    textStyle: TextStyle(fontSize: fourteenPx, fontWeight: FontWeight.w600),
  );

  /// Theme for radio selection items
  static ActionListTileTheme get radioTheme => ActionListTileTheme(
    padding: paddingH12V12,
    containerHeight: fiftyPx,
    borderRadius: radius12,
  );
}
