import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_ui_state.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/widgets/general_settings_card.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/widgets/notification_settings_card.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/widgets/support_app_banner.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Settings page for One Ummah app
/// Displays all app settings organized in expandable cards
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final SettingsUiState uiState = presenter.currentUiState;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: CustomAppBar(
            title: l10n.settings,
            centerTitle: false,
            isRoot: false,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: sixteenPx),
            child: Column(
              children: [
                // General Settings
                GeneralSettingsCard(presenter: presenter, uiState: uiState),
                gapH15,

                // // Display Settings
                // DisplaySettingsCard(presenter: presenter, uiState: uiState),
                // gapH12,

                // // Font Settings
                // FontSet«tingsCard(presenter: presenter, uiState: uiState),
                // gapH12,

                // // Appearance Settings
                // AppearanceSettingsCard(presenter: presenter, uiState: uiState),
                // gapH12,

                // Notification Settings
                NotificationSettingsCard(
                  presenter: presenter,
                  uiState: uiState,
                ),
                gapH20,

                // Support App Banner
                const SupportAppBanner(),
                gapH20,
              ],
            ),
          ),
        );
      },
    );
  }
}
