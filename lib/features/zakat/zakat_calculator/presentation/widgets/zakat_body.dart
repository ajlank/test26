import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_presenter.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_ui_state.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_entire_report_screen.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_form_template.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/widgets/zakat_result_screen.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';

class ZakatBody extends StatefulWidget {
  final ZakatCalculatorPresenter presenter;
  final ZakatCalculatorUiState uiState;

  const ZakatBody({super.key, required this.presenter, required this.uiState});

  @override
  State<ZakatBody> createState() => ZakatBodyState();
}

class ZakatBodyState extends State<ZakatBody> {
  @override
  Widget build(BuildContext context) {
    if (widget.uiState.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primaryColor),
      );
    }

    final double screenWidth = MediaQuery.of(context).size.width;
    final ZakatStep currentStep = widget.uiState.currentStep;

    // Helper function to calculate position based on step
    // SurahPage pattern: left position determines visibility
    double getStepPosition(ZakatStep step) {
      final int currentIndex = currentStep.index;
      final int stepIndex = step.index;

      if (stepIndex < currentIndex) {
        // Previous steps: slide to left (off-screen, hidden)
        return -screenWidth;
      } else if (stepIndex == currentIndex) {
        // Current step: center position (visible)
        return 0.0;
      } else {
        // Future steps: slide to right (off-screen, waiting)
        return screenWidth;
      }
    }

    return Stack(
      children: [
        // Step 1: Personal Assets
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.personalAssets),
          right: -getStepPosition(ZakatStep.personalAssets),
          top: 0,
          bottom: 0,
          child: buildStepForm(context, ZakatStep.personalAssets),
        ),

        // Step 2: Business Sole Proprietorship
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.businessSoleProprietorship),
          right: -getStepPosition(ZakatStep.businessSoleProprietorship),
          top: 0,
          bottom: 0,
          child: buildStepForm(context, ZakatStep.businessSoleProprietorship),
        ),

        // Step 3: Joint Proprietorship
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.jointProprietorship),
          right: -getStepPosition(ZakatStep.jointProprietorship),
          top: 0,
          bottom: 0,
          child: buildStepForm(context, ZakatStep.jointProprietorship),
        ),

        // Step 4: Zakatable Assets Invested
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.zakatableAssetsInvested),
          right: -getStepPosition(ZakatStep.zakatableAssetsInvested),
          top: 0,
          bottom: 0,
          child: buildStepForm(context, ZakatStep.zakatableAssetsInvested),
        ),

        // Step 5: Result Screen
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.resultScreen),
          right: -getStepPosition(ZakatStep.resultScreen),
          top: 0,
          bottom: 0,
          child: ZakatResultScreen(
            presenter: widget.presenter,
            uiState: widget.uiState,
          ),
        ),

        // Step 6: Entire Report
        AnimatedPositioned(
          duration: AnimationDurations.extended,
          curve: Curves.fastEaseInToSlowEaseOut,
          left: getStepPosition(ZakatStep.entireReport),
          right: -getStepPosition(ZakatStep.entireReport),
          top: 0,
          bottom: 0,
          child: ZakatEntireReportScreen(
            presenter: widget.presenter,
            uiState: widget.uiState,
          ),
        ),
      ],
    );
  }

  Widget buildStepForm(BuildContext context, ZakatStep step) {
    final ZakatStepMetadata metadata = widget.presenter.getStepMetadata(step);
    final ThemeData theme = Theme.of(context);
    final themeColor = context.colors;

    final List<Widget> fields = [];
    for (final ZakatFieldConfig fieldConfig in metadata.fields) {
      fields.add(
        UserInputField.withHeader(
          label: fieldConfig.label,
          labelFontSize: 14.0,
          labelColor: context.colors.titleColor,
          focusedLabelColor: context.colors.primaryColor100,
          textEditingController: fieldConfig.controller,
          hintText: 'Enter amount',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          ],
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            fontSize: fourteenPx,
            color: themeColor.subTitleColor.withValues(alpha: 0.5),
          ),
          showPrefixIcon: false,
          showSuffixIcon: true,
          suffixIconPath: SvgPath.icTaka,
          borderRadius: radius6,
          fillColor: context.colors.secondaryButtonBgColor.withValues(
            alpha: 0.2,
          ),
          focusedFillColor: context.colors.cardColor,
          borderColor: context.colors.inputBorderColor.withValues(alpha: 0.1),
          borderWidth: 0.8,
          focusedBorderColor: context.colors.primaryColor100,
        ),
      );
      fields.add(gapH10);
    }

    return ZakatFormTemplate(
      key: ValueKey(step.name),
      title: metadata.title,
      subtitle: metadata.subtitle,
      onNext: widget.presenter.nextStep,
      fields: fields,
    );
  }
}
