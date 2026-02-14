import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_presenter.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_ui_state.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/widgets/daily_dua_body.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class DailyDuaPage extends StatelessWidget {
  const DailyDuaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DailyDuaPresenter presenter = locate<DailyDuaPresenter>();
    final ThemeData themeData = Theme.of(context);

    return PresentableWidgetBuilder<DailyDuaPresenter>(
      presenter: presenter,
      builder: () {
        final DailyDuaUiState uiState = presenter.currentUiState;

        // Get language and Arabic font from settings
        final settingsPresenter = locate<SettingsPresenter>();

        final String arabicFontFamily =
            settingsPresenter.currentUiState.selectedArabicFont.fontFamily;

        return Theme(
          data: themeData.copyWith(
            textTheme: themeData.textTheme.apply(
              fontFamily: context.isBengali
                  ? FontFamily.kalpurush
                  : FontFamily.poppins,
            ),
          ),
          child: Scaffold(
            appBar: CustomAppBar(
              title: context.l10n.dailyDua,
              centerTitle: true,
            ),
            body: DailyDuaBody(
              presenter: presenter,
              uiState: uiState,
              arabicFontFamily: arabicFontFamily,
            ),
          ),
        );
      },
    );
  }
}
