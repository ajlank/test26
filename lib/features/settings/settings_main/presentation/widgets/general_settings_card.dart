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
import 'package:one_ummah/l10n/app_localizations.dart';

/// General Settings card with Language, Translation, Tafseer, Audio, and Keep Screen On options
class GeneralSettingsCard extends StatelessWidget {
  const GeneralSettingsCard({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  final SettingsPresenter presenter;
  final SettingsUiState uiState;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final AppLocalizations l10n = context.l10n;

    return ExpandableWidget.list(
      title: l10n.generalSettings,
      headerLeading: SvgImage(
        SvgPath.icSetting2,
        width: 25,
        height: 25,
        color: themeColor.primaryColor,
      ),
      isExpanded: uiState.isGeneralExpanded,
      onHeaderTap: presenter.toggleGeneralExpansion,
      items: const [AppLanguageItem(), gapH16, KeepScreenOnItem(), gapH8],
      theme: ExpandableTheme(
        headerPadding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: eighteenPx,
        ),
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
