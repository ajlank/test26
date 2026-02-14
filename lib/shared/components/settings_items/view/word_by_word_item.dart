import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/action_list_tile_widget.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/src/models/action_list_tile_theme.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';
import 'package:one_ummah/shared/components/settings_items/settings_item_theme.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/src/flexi_bottom_sheet_widget.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Reusable Word by Word toggle with language selector - can be used anywhere
class WordByWordItem extends StatelessWidget {
  const WordByWordItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();
    final AppLocalizations l10n = context.l10n;

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        final bool showWordByWord = presenter.currentUiState.showWordByWord;
        final String wordByWordLanguage =
            presenter.currentUiState.wordByWordLanguage;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ActionListTile.switchOnly(
              title: l10n.wordByWord,
              switchValue: showWordByWord,
              onSwitchChanged: presenter.toggleShowWordByWord,
              theme: SettingsItemTheme.switchTheme,
            ),
            gapH8,
            SelectionBox(
              value: wordByWordLanguage,
              isEnabled: showWordByWord,
              onTap: () => _showWordByWordLanguageBottomSheet(
                context,
                presenter,
                wordByWordLanguage,
                l10n,
              ),
            ),
          ],
        );
      },
    );
  }

  /// Show word-by-word language selection bottom sheet
  void _showWordByWordLanguageBottomSheet(
    BuildContext context,
    SettingsPresenter presenter,
    String currentLanguage,
    AppLocalizations l10n,
  ) {
    FlexiBottomSheet.show<String>(
      context: context,
      title: l10n.selectLanguage,
      useDynamicHeight: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          gapH16,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: SettingsPresenter.wordByWordLanguages.length,
            padding: EdgeInsets.zero,
            separatorBuilder: (context, index) => gapH8,
            itemBuilder: (context, index) {
              final String language =
                  SettingsPresenter.wordByWordLanguages[index];
              final bool isSelected = language == currentLanguage;

              return ActionListTile.radio(
                title: language,
                radioValue: true,
                radioGroupValue: isSelected,
                onRadioChanged: (value) {
                  Navigator.of(context).pop(language);
                },
                theme: ActionListTileTheme(
                  padding: paddingH12,
                  containerHeight: fiftyPx,
                  borderRadius: radius12,
                ),
              );
            },
          ),
          gapH20,
        ],
      ),
    ).then((String? selectedValue) {
      if (selectedValue != null && selectedValue != currentLanguage) {
        presenter.changeWordByWordLanguage(selectedValue);
      }
    });
  }
}
