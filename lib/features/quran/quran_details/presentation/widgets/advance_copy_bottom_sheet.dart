import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/copy_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/copy_presenter.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/advanced_range_slider/advanced_range_slider.dart';
import 'package:one_ummah/shared/external_libs/bottom_sheet_header.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';
import 'package:one_ummah/core/utility/navigation_helpers.dart';

/// Advance Copy Bottom Sheet for Quran Details
/// Allows users to copy multiple ayahs at once with different copy modes
class AdvanceCopyBottomSheet extends StatelessWidget {
  const AdvanceCopyBottomSheet({
    super.key,
    required this.surahId,
    required this.surahName,
    required this.totalAyahs,
  });

  final int surahId;
  final String surahName;
  final int totalAyahs;

  static Future<void> show({
    required BuildContext context,
    required int surahId,
    required String surahName,
    required int totalAyahs,
  }) async {
    final CopyPresenter presenter = locate<CopyPresenter>();
    presenter.resetState();
    presenter.updateSurahName(surahName);
    presenter.updateAyahRange(1, totalAyahs);

    await FlexiBottomSheet.show(
      context: context,
      backgroundColor: AppColor.white,
      useDynamicHeight: true,
      titleWidget: BottomSheetHeader(title: surahName),
      child: AdvanceCopyBottomSheet(
        surahId: surahId,
        surahName: surahName,
        totalAyahs: totalAyahs,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;
    final Color primaryColor = context.colors.primaryColor;
    final l10n = context.l10n;
    final CopyPresenter presenter = locate<CopyPresenter>();

    return PresentableWidgetBuilder<CopyPresenter>(
      presenter: presenter,
      builder: () {
        final uiState = presenter.currentUiState;

        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: paddingH20,
                child: Column(
                  children: [
                    gapH15,
                    Text(
                      l10n.selectAyahsToCopy,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: context.labelSmallFontSize,
                      ),
                    ),
                    gapH10,
                    SizedBox(
                      height: fiftyPx,
                      child: Row(
                        children: [
                          Text(
                            1.toLocalizedString(context),
                            style: textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                              fontSize: context.labelSmallFontSize,
                            ),
                          ),
                          Flexible(
                            child: AdvancedRangeSlider(
                              tooltip: FlutterSliderTooltip(
                                format: (String value) =>
                                    value.replaceAll('.0', ''),
                                textStyle: TextStyle(
                                  color: primaryColor,
                                  fontSize: context.headlineMediumFontSize,
                                  fontWeight: FontWeight.w600,
                                ),
                                boxStyle: FlutterSliderTooltipBox(
                                  decoration: BoxDecoration(
                                    color: theme.cardColor,
                                    borderRadius: radius8,
                                    boxShadow: [
                                      BoxShadow(
                                        color: primaryColor.withValues(
                                          alpha: 0.04,
                                        ),
                                        blurRadius: fivePx,
                                        spreadRadius: onePx,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              values: [
                                uiState.startAyah.toDouble(),
                                uiState.endAyah.toDouble(),
                              ],
                              trackBar: FlutterSliderTrackBar(
                                activeTrackBarHeight: fourPx,
                                inactiveTrackBarHeight: fourPx,
                                inactiveTrackBar: BoxDecoration(
                                  borderRadius: radius20,
                                  color: primaryColor.withValues(alpha: 0.1),
                                ),
                                activeTrackBar: BoxDecoration(
                                  borderRadius: BorderRadius.circular(fourPx),
                                  color: primaryColor,
                                ),
                              ),
                              rangeSlider: true,
                              max: totalAyahs.toDouble(),
                              min: 1,
                              rightHandler: FlutterSliderHandler(
                                decoration: const BoxDecoration(),
                                child: Container(
                                  height: seventeenPx,
                                  width: seventeenPx,
                                  decoration: BoxDecoration(
                                    color: primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              handler: FlutterSliderHandler(
                                decoration: const BoxDecoration(),
                                child: Container(
                                  height: seventeenPx,
                                  width: seventeenPx,
                                  decoration: BoxDecoration(
                                    color: primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              onDragging:
                                  (
                                    int index,
                                    double lowerValue,
                                    double upperValue,
                                  ) {
                                    presenter.updateAyahRange(
                                      lowerValue.toInt(),
                                      upperValue.toInt(),
                                    );
                                  },
                            ),
                          ),
                          Text(
                            totalAyahs.toLocalizedString(context),
                            style: textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                              fontSize: context.labelSmallFontSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              gapH15,
              // Copy type radio buttons
              Padding(
                padding: const EdgeInsets.only(left: sixPx),
                child: Column(
                  children: [
                    ActionListTile.radio(
                      title: l10n.normalCopy,
                      radioValue: true,
                      radioGroupValue:
                          uiState.selectedCopyType == CopyType.normalCopy,
                      onRadioChanged: (_) =>
                          presenter.updateCopyType(CopyType.normalCopy),
                      theme: ActionListTileTheme(
                        textStyle: TextStyle(
                          fontSize: context.labelSmallFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    gapH5,
                    ActionListTile.radio(
                      title: l10n.copyOnlyTranslation,
                      radioValue: true,
                      radioGroupValue:
                          uiState.selectedCopyType == CopyType.translationCopy,
                      onRadioChanged: (_) =>
                          presenter.updateCopyType(CopyType.translationCopy),
                      theme: ActionListTileTheme(
                        textStyle: TextStyle(
                          fontSize: context.labelSmallFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    gapH5,
                    ActionListTile.radio(
                      title: l10n.copyOnlyArabic,
                      radioValue: true,
                      radioGroupValue:
                          uiState.selectedCopyType == CopyType.arabicCopy,
                      onRadioChanged: (_) =>
                          presenter.updateCopyType(CopyType.arabicCopy),
                      theme: ActionListTileTheme(
                        textStyle: TextStyle(
                          fontSize: context.labelSmallFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              gapH15,
              Padding(
                padding: paddingH20,
                child: TwoWayActionButton(
                  theme: theme,
                  submitButtonTitle: l10n.copyAyah,
                  cancelButtonTitle: l10n.cancel,
                  isLoading: uiState.isLoading,
                  buttonRadius: twelvePx,
                  buttonHeight: fiftyPx,
                  onCancelButtonTap: () => context.navigatorPop(),
                  onSubmitButtonTap: uiState.isLoading
                      ? null
                      : () async {
                          await presenter.copyAyahs(
                            surahId: surahId,
                            totalAyahs: totalAyahs,
                            context: context,
                          );
                          if (context.mounted) {
                            final String? message =
                                presenter.currentUiState.userMessage;
                            if (message != null && message.isNotEmpty) {
                              showCopySuccessMessage(message: message);
                            }
                            context.navigatorPop();
                          }
                        },
                ),
              ),
              gapH18,
            ],
          ),
        );
      },
    );
  }
}
