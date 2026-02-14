import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_ui_state.dart';
import 'package:one_ummah/shared/components/expandable/expandable_widget/expandable_widget_export.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';

/// Appearance Settings card with theme and view mode options
class AppearanceSettingsCard extends StatelessWidget {
  const AppearanceSettingsCard({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  final SettingsPresenter presenter;
  final SettingsUiState uiState;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return ExpandableWidget.list(
      title: 'Theme Settings',
      headerLeading: SvgImage(
        SvgPath.icAppearance,
        width: twentyPx,
        height: twentyPx,
        color: themeColor.primaryColor,
      ),
      isExpanded: uiState.isAppearanceExpanded,
      onHeaderTap: presenter.toggleAppearanceExpansion,
      items: const [ThemeModeItem(), gapH20, ViewModeItem(), gapH16],
      theme: ExpandableTheme(
        headerPadding: padding16,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: eightPx,
        ),
        borderRadius: radius12,
        enableRipple: false,
        trailingIconColor: themeColor.primaryColor,
        collapsedBackgroundColor: themeColor.cardBgColor,
        expandedBackgroundColor: themeColor.cardBgColor,
      ),
    );
  }
}
