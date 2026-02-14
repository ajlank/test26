import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';

/// Reusable Memorize Notification toggle - can be used anywhere
class MemorizeNotificationItem extends StatelessWidget {
  const MemorizeNotificationItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return ActionListTile.switchOnly(
          title: context.l10n.memorizationSettings,
          switchValue: presenter.currentUiState.memorizeNotificationEnabled,
          onSwitchChanged: presenter.toggleMemorizeNotification,
          theme: SettingsItemTheme.switchTheme,
        );
      },
    );
  }
}
