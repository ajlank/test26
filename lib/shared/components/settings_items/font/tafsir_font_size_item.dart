import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/settings/presentation/widgets/custom_settings_slider.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Reusable Tafsir Font Size slider - can be used anywhere
class TafsirFontSizeItem extends StatelessWidget {
  const TafsirFontSizeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return CustomSettingsSlider(
          label: l10n.tafsirFontSize,
          value: presenter.currentUiState.tafsirFontSize,
          min: 12.0,
          max: 36.0,
          padding: EdgeInsets.zero,
          onChanged: presenter.changeTafsirFontSize,
        );
      },
    );
  }
}
