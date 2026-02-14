import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/tajweed_rules/presentation/pages/tajweed_rules_page.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

/// Reusable Tajweed toggle with rules link - can be used anywhere
class TajweedItem extends StatelessWidget {
  const TajweedItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final bool showTajweed = presenter.currentUiState.showTajweed;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ActionListTile.switchOnly(
              title: l10n.tajweedColor,
              switchValue: showTajweed,
              onSwitchChanged: presenter.toggleShowTajweed,
              theme: SettingsItemTheme.switchTheme,
            ),
            gapH8,
            SelectionBox(
              value: l10n.viewTajweedRules,
              isEnabled: showTajweed,
              onTap: () => context.navigatorPush(const TajweedRulesPage()),
            ),
          ],
        );
      },
    );
  }
}
