import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart'
    hide fortyEightPx, fiftyPx;
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart'
    hide sixteenPx, twelvePx, fortyFourPx;
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_presenter.dart';
import 'package:one_ummah/features/dua/schedule/presentation/widgets/edit_schedule_plan_bottom_sheet.dart';
import 'package:one_ummah/shared/components/buttons/two_way_action_button.dart';
import 'package:one_ummah/shared/components/draggable_custom_bottom_sheet/draggable_custom_bottom_sheet.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/user_input_field.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';

enum ScheduleBottomSheetResult { none, createPlan }

class ScheduleBottomSheet extends StatelessWidget {
  final int? duaId;
  final Function()? onDone;
  final SchedulePresenter presenter;

  const ScheduleBottomSheet({
    super.key,
    this.duaId,
    this.onDone,
    required this.presenter,
  });

  static Future<void> show({
    required BuildContext context,
    required SchedulePresenter presenter,
    int? duaId,
    Function()? onDone,
  }) async {
    if (!context.mounted) return;

    // Pre-load schedule data before showing the bottom sheet
    await presenter.loadSchedulePlansForDua(duaId: duaId);
    if (!context.mounted) return;

    while (context.mounted) {
      final ScheduleBottomSheetResult? result =
          await DraggableCustomBottomSheet.show<ScheduleBottomSheetResult?>(
            context: context,
            title: context.l10n.addToSchedule,
            backgroundColor: AppColor.white,
            child: ScheduleBottomSheet(
              duaId: duaId,
              onDone: onDone,
              presenter: presenter,
            ),
            initialChildSize: 0.88,
            minChildSize: 0.4,
          );

      if (!context.mounted) return;

      if (result == ScheduleBottomSheetResult.createPlan) {
        // Show create plan bottom sheet
        final newPlan = await EditSchedulePlanBottomSheet.show(
          context: context,
          isEdit: false,
        );

        if (newPlan != null && context.mounted) {
          // Create the plan using the presenter
          final createdPlan = await presenter.createSchedulePlan(
            context: context,
            planName: newPlan.planName,
            notificationsEnabled: newPlan.notificationsEnabled,
            reminderHour: newPlan.reminderHour,
            reminderMinute: newPlan.reminderMinute,
          );

          // If dua is provided, add it to the new plan
          if (createdPlan != null &&
              duaId != null &&
              createdPlan.id != null &&
              context.mounted) {
            await presenter.addDuaToPlan(
              context: context,
              duaId: duaId,
              plan: createdPlan,
            );
            presenter.toggleScheduleSelection(createdPlan.id!);
          }

          // Reload plans
          await presenter.loadSchedulePlansForDua(duaId: duaId);
        }

        if (!context.mounted) return;
        continue;
      }

      break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppThemeColor themeColor = context.colors;
    final l10n = context.l10n;

    return Padding(
      padding: paddingH12,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  gapH10,
                  UserInputField(
                    textEditingController: presenter.searchController,
                    borderColor: themeColor.borderColor,
                    fillColor: themeColor.completedTextColor,
                    prefixIconPath: SvgPath.icSearch,
                    hintText: l10n.searchSchedulePlans,
                    onChanged: (value) {},
                    showSuffixIcon:
                        presenter.currentUiState.searchQuery.isNotEmpty,
                    onTapSuffixIcon: () {
                      presenter.clearSearch();
                    },
                  ),
                  gapH16,
                  Expanded(
                    child: Obx(() {
                      final uiState = presenter.uiState.value;

                      if (uiState.isLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: themeColor.primaryColor,
                          ),
                        );
                      }

                      final filteredPlans = uiState.filteredPlans;

                      if (filteredPlans.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.noSchedulePlansFound,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: themeColor.textSecondaryColor,
                                ),
                              ),
                              gapH8,
                              Text(
                                l10n.createPlanToStartScheduling,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: themeColor.textSecondaryColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: filteredPlans.length,
                        padding: const EdgeInsets.only(bottom: 30),
                        itemBuilder: (context, index) {
                          final SchedulePlanEntity plan = filteredPlans[index];
                          return _buildPlanItem(
                            context,
                            plan,
                            uiState.selectedPlanIds,
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
            TwoWayActionButton(
              theme: theme,
              cancelButtonTitle: l10n.createPlan,
              submitButtonTitle: l10n.done,
              buttonRadius: twelvePx,
              buttonHeight: fiftyPx,
              cancelButtonBgColor: themeColor.primaryColor.withValues(
                alpha: 0.1,
              ),
              onSubmitButtonTap: () async {
                await _savePlansForDua(context);
              },
              onCancelButtonTap: () async {
                if (context.mounted) {
                  context.navigatorPop(
                    result: ScheduleBottomSheetResult.createPlan,
                  );
                }
              },
            ),
            gapH18,
          ],
        ),
      ),
    );
  }

  Widget _buildPlanItem(
    BuildContext context,
    SchedulePlanEntity plan,
    Set<int> selectedPlanIds,
  ) {
    final l10n = context.l10n;
    final bool isSelected = selectedPlanIds.contains(plan.id);
    final String timeText = presenter.getFormattedPlanTime(plan);
    final String subtitle = '${plan.duaCount ?? 0} ${l10n.duas} • $timeText';

    return ActionListTile.checkbox(
      title: plan.planName,
      subtitle: subtitle,
      checkboxValue: isSelected,
      theme: ActionListTileTheme(
        padding: EdgeInsets.zero,
        textStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: context.labelSmallFontSize,
        ),
      ),
      onCheckboxChanged: (value) {
        presenter.toggleScheduleSelection(plan.id!);
      },
    );
  }

  Future<void> _savePlansForDua(BuildContext context) async {
    if (duaId != null) {
      await presenter.saveSchedulesForDua(context: context, duaId: duaId!);
    }

    onDone?.call();

    if (context.mounted) {
      context.navigatorPop();
    }
  }
}
