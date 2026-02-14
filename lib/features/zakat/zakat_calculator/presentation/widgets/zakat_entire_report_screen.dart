import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/app_formatter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_presenter.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_ui_state.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_card_container.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';

class ZakatEntireReportScreen extends StatelessWidget {
  final ZakatCalculatorPresenter presenter;
  final ZakatCalculatorUiState uiState;

  const ZakatEntireReportScreen({
    super.key,
    required this.presenter,
    required this.uiState,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;

    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        children: [
          ZakatCardContainer(
            margin: const EdgeInsets.symmetric(vertical: sixteenPx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'Your Entire Report',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: eighteenPx,
                      fontWeight: FontWeight.w600,
                      color: themeColor.titleColor,
                    ),
                  ),
                ),
                Divider(
                  color: AppColor.subTitleColorLight.withValues(alpha: 0.15),
                ),
                gapH8,

                // Personal Assets Section
                const ZakatReportHeader(title: 'Personal Assets'),
                ZakatReportItem(
                  label: 'Precious Ornaments: Gold, Silver, etc.',
                  value: presenter.pGoldSilverController.text.isNotEmpty
                      ? double.tryParse(presenter.pGoldSilverController.text) ??
                            0
                      : 0,
                  index: 0,
                ),
                ZakatReportItem(
                  label: 'Bank Deposits: Fixed, Savings, Current, etc.',
                  value: presenter.pBankDepositsController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.pBankDepositsController.text,
                            ) ??
                            0
                      : 0,
                  index: 1,
                ),
                ZakatReportItem(
                  label: 'Shares, Savings, Insurance',
                  value: presenter.pSharesInsuranceController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.pSharesInsuranceController.text,
                            ) ??
                            0
                      : 0,
                  index: 2,
                ),
                ZakatReportItem(
                  label: 'Foreign Currency, FC Account',
                  value: presenter.pForeignCurrencyController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.pForeignCurrencyController.text,
                            ) ??
                            0
                      : 0,
                  index: 3,
                ),

                // Business Assets (Sole Proprietorship)
                const ZakatReportHeader(
                  title: 'Business Assets (Sole Proprietorship)',
                ),
                ZakatReportItem(
                  label: 'Precious Ornaments: Gold, Silver, etc.',
                  value: presenter.sGoldSilverController.text.isNotEmpty
                      ? double.tryParse(presenter.sGoldSilverController.text) ??
                            0
                      : 0,
                  index: 0,
                ),
                ZakatReportItem(
                  label: 'Bank Deposits: Fixed, Savings, Current, etc.',
                  value: presenter.sBankDepositsController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.sBankDepositsController.text,
                            ) ??
                            0
                      : 0,
                  index: 1,
                ),
                ZakatReportItem(
                  label: 'Shares, Savings, Insurance',
                  value: presenter.sSharesInsuranceController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.sSharesInsuranceController.text,
                            ) ??
                            0
                      : 0,
                  index: 2,
                ),
                ZakatReportItem(
                  label: 'Foreign Currency, FC Account',
                  value: presenter.sForeignCurrencyController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.sForeignCurrencyController.text,
                            ) ??
                            0
                      : 0,
                  index: 3,
                ),

                // Joint Proprietorship/Partnership
                const ZakatReportHeader(
                  title: 'Joint Proprietorship/Partnership (Your Share)',
                ),
                ZakatReportItem(
                  label: 'Precious Ornaments: Gold, Silver, etc.',
                  value: presenter.jGoldSilverController.text.isNotEmpty
                      ? double.tryParse(presenter.jGoldSilverController.text) ??
                            0
                      : 0,
                  index: 0,
                ),
                ZakatReportItem(
                  label: 'Bank Deposits: Fixed, Savings, Current, etc.',
                  value: presenter.jBankDepositsController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.jBankDepositsController.text,
                            ) ??
                            0
                      : 0,
                  index: 1,
                ),
                ZakatReportItem(
                  label: 'Shares, Savings, Insurance',
                  value: presenter.jSharesInsuranceController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.jSharesInsuranceController.text,
                            ) ??
                            0
                      : 0,
                  index: 2,
                ),
                ZakatReportItem(
                  label: 'Foreign Currency, FC Account',
                  value: presenter.jForeignCurrencyController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.jForeignCurrencyController.text,
                            ) ??
                            0
                      : 0,
                  index: 3,
                ),

                // Invested Assets
                const ZakatReportHeader(title: 'Zakatable Assets Invested'),
                ZakatReportItem(
                  label: 'Assets invested in industry/business',
                  value: presenter.iInvestedAssetsController.text.isNotEmpty
                      ? double.tryParse(
                              presenter.iInvestedAssetsController.text,
                            ) ??
                            0
                      : 0,
                  index: 0,
                ),

                // Summary
                const ZakatReportHeader(title: 'Total Zakat Summary'),
                ZakatReportItem(
                  label: 'Total eligible wealth for Zakat',
                  value: uiState.zakatableWealth,
                  index: 0,
                ),
                ZakatReportItem(
                  label: 'Your total zakat this year (2.5%)',
                  value: uiState.totalZakat,
                  index: 1,
                ),
                ZakatReportItem(
                  label: 'Nisab (minimum threshold for Zakat)',
                  value: uiState.nisabValue,
                  index: 2,
                ),

                gapH20,

                SubmitButton(
                  onTap: () async {
                    await presenter.downloadReport();
                  },
                  title: 'Download Report',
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

class ZakatReportHeader extends StatelessWidget {
  final String title;

  const ZakatReportHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;
    final Color lightGreen = themeColor.primaryColor10;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: tenPx, horizontal: tenPx),
      margin: const EdgeInsets.only(top: sixteenPx, bottom: twelvePx),
      decoration: BoxDecoration(color: lightGreen, borderRadius: radius4),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: sixteenPx,
          color: themeColor.primaryColor,
        ),
      ),
    );
  }
}

class ZakatReportItem extends StatelessWidget {
  final String label;
  final double value;
  final int index;

  const ZakatReportItem({
    super.key,
    required this.label,
    required this.value,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;
    final AppFormatter formatter = AppFormatter();

    // final bool isSummary = label.contains('Total eligible') ||
    //     label.contains('Your total zakat');
    final Color backgroundColor = index.isEven
        ? AppColor.subTitleColorLight.withValues(alpha: 0.05)
        : themeColor.cardBgColor;

    final String formattedValue = formatter.formatDoubleToCommaString(value);

    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(
        vertical: fourteenPx,
        horizontal: tenPx,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 18.0),
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: fourteenPx,
                  // fontWeight: isSummary ? FontWeight.w600 : FontWeight.w400,
                  color: themeColor.textPrimaryColor,
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            height: 35,
            color: AppColor.subTitleColorLight.withValues(alpha: 0.2),
          ),
          gapW30,
          Row(
            children: [
              Text(
                formattedValue,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: fourteenPx,
                  // fontWeight: isSummary ? FontWeight.w600 : FontWeight.w500,
                  color: themeColor.textPrimaryColor,
                ),
              ),
              gapW8,
              SvgPicture.asset(SvgPath.icTaka, width: 16, height: 16),
            ],
          ),
        ],
      ),
    );
  }
}
