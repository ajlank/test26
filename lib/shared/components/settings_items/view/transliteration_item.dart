import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';

/// Reusable Transliteration toggle - can be used anywhere.
/// Shows transliteration text in word-by-word view.
class TransliterationItem extends StatelessWidget {
  const TransliterationItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final bool showTransliteration =
            presenter.currentUiState.showTransliteration;
        final bool showWordByWord = presenter.currentUiState.showWordByWord;

        return ActionListTile.switchOnly(
          title: 'Transliteration',
          subtitle: 'Show pronunciation guide in word-by-word',
          switchValue: showTransliteration,
          onSwitchChanged: presenter.toggleShowTransliteration,
          enabled: showWordByWord,
          theme: SettingsItemTheme.switchTheme,
        );
      },
    );
  }
}
