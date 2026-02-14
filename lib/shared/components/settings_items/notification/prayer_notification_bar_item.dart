import 'dart:io';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';

/// Reusable Prayer Notification Bar toggle - shows prayer times in notification bar
/// This feature is Android only
class PrayerNotificationBarItem extends StatelessWidget {
  const PrayerNotificationBarItem({super.key});

  @override
  Widget build(BuildContext context) {
    // Only show on Android
    if (!Platform.isAndroid) {
      return const SizedBox.shrink();
    }

    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final l10n = context.l10n;
    final switchTheme = SettingsItemTheme.switchThemeOf(context);

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return ActionListTile.switchOnly(
          title: l10n.prayerTimesNotification,
          switchValue: presenter.currentUiState.prayerNotificationBarEnabled,
          onSwitchChanged: presenter.togglePrayerNotificationBar,
          theme: switchTheme,
        );
      },
    );
  }
}
