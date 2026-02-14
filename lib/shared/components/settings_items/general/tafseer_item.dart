import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/add_tafsir_sources_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/selectors/selection_box/selection_box.dart';

/// Reusable Tafseer selector - can be used anywhere
class TafseerItem extends StatelessWidget {
  const TafseerItem({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsPresenter presenter = locate<SettingsPresenter>();

    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: presenter,
      builder: () {
        return SelectionBox(
          title: 'Tafseer',
          value: presenter.currentUiState.selectedTafseer,
          onTap: () => context.navigatorPush(const AddTafsirSourcesPage()),
        );
      },
    );
  }
}
