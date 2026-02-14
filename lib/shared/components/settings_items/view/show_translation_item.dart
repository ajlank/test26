import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Reusable Show Translation toggle - can be used anywhere
class ShowTranslationItem extends StatelessWidget {
  const ShowTranslationItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return ActionListTile.switchOnly(
          title: l10n.showTranslation,
          switchValue: presenter.currentUiState.showTranslation,
          onSwitchChanged: (value) =>
              presenter.toggleShowTranslation(value, context: context),
          theme: SettingsItemTheme.switchTheme,
        );
      },
    );
  }
}
