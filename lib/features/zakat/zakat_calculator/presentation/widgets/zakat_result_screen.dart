import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/app_formatter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_presenter.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_ui_state.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_card_container.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_result_row.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

class ZakatResultScreen extends StatelessWidget {
  final ZakatCalculatorPresenter presenter;
  final ZakatCalculatorUiState uiState;

  const ZakatResultScreen({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;
    final AppFormatter formatter = AppFormatter();

    final String zakatableWealth = formatter.formatDoubleToCommaString(
      uiState.zakatableWealth,
    );
    final String totalZakat = formatter.formatDoubleToCommaString(
      uiState.totalZakat,
    );

    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        children: [
          ZakatCardContainer(
            margin: const EdgeInsets.symmetric(vertical: sixteenPx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ZakatResultRow(
                  label: 'The amount of your Zakatable wealth',
                  value: zakatableWealth,
                ),
                gapH20,
                ZakatResultRow(
                  label: 'Your total Zakat this year:',
                  value: totalZakat,
                ),
                gapH20,
                Text(
                  'This year (${DateTime.now().year}), the minimum amount of Zakatable assets is Tk ${uiState.nisabValue.toStringAsFixed(0)}, the amount of Zakat is 2.50%.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: twelvePx,
                    color: themeColor.subTitleColor,
                  ),
                ),
                gapH20,
                SubmitButton(
                  onTap: presenter.nextStep,
                  title: 'Generate Report',
                  buttonRadius: sixPx,
                  buttonColor: themeColor.primaryColor,
                  textColor: themeColor.primaryColor1,
                ),
              ],
            ),
          ),
          gapH32,
        ],
      ),
    );
  }
}
