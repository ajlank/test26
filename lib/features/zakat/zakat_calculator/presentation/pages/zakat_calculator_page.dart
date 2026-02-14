import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
// import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_presenter.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_ui_state.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_body.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class ZakatCalculatorPage extends StatelessWidget {
  const ZakatCalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ZakatCalculatorPresenter presenter =
        locate<ZakatCalculatorPresenter>();
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<ZakatCalculatorPresenter>(
      presenter: presenter,
      builder: () {
        final ZakatCalculatorUiState uiState = presenter.currentUiState;
        final ZakatStep currentStep = uiState.currentStep;

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Zakat Calculator',
            centerTitle: true,
            leading: IconButton(
              icon: SvgPicture.asset(
                SvgPath.icNext2,
                colorFilter: ColorFilter.mode(
                  themeColor.titleColor,
                  BlendMode.srcIn,
                ),
              ),
              onPressed: () {
                if (currentStep == ZakatStep.personalAssets) {
                  context.navigatorPop();
                } else {
                  presenter.backStep();
                }
              },
            ),
          ),
          body: ZakatBody(presenter: presenter, uiState: uiState),
        );
      },
    );
  }
}
