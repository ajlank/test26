import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/presenter/aamal_home_presenter.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/widgets/add_edit_task_bottom_sheet.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/widgets/challenges_banner_card.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/widgets/checklist_item_tile.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/widgets/date_picker_strip.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/widgets/progress_header.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';

/// Main page for the Aamal Checklist feature
class AamalHomePage extends StatefulWidget {
  const AamalHomePage({super.key});

  @override
  State<AamalHomePage> createState() => _AamalHomePageState();
}

class _AamalHomePageState extends State<AamalHomePage> {
  late final AamalHomePresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = loadPresenter(locate<AamalHomePresenter>());
  }

  void _showAddTaskBottomSheet(BuildContext context) {
    AddEditTaskBottomSheet.show(
      context: context,
      isEdit: false,
      onSave: (nameEn, nameBn) async {
        await _presenter.addTask(nameEn: nameEn, nameBn: nameBn);
      },
    );
  }

  void _showEditTaskBottomSheet(BuildContext context, AamalTaskEntity task) {
    AddEditTaskBottomSheet.show(
      context: context,
      task: task,
      isEdit: true,
      onSave: (nameEn, nameBn) async {
        await _presenter.updateTask(
          taskId: task.id,
          nameEn: nameEn,
          nameBn: nameBn,
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, AamalTaskEntity task) {
    final themeColor = context.colors;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: Text(
          'Are you sure you want to delete "${task.getName(context.languageCode)}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: themeColor.subTitleColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _presenter.deleteTask(task.id);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColor.errorColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return PresentableWidgetBuilder<AamalHomePresenter>(
      presenter: _presenter,
      builder: () {
        final state = _presenter.currentUiState;

        return Scaffold(
          backgroundColor: themeColor.backgroundColor,
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddTaskBottomSheet(context),
            backgroundColor: themeColor.primaryColor,
            child: const Icon(Icons.add, color: AppColor.white),
          ),
          appBar: AppBar(
            backgroundColor: AppColor.homeAppBarBgColor,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: AppColor.white),
              onPressed: () => context.navigatorPop(),
            ),
            title: Text(
              'Checklist',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w600,
                fontSize: context.titleLargeFontSize,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.access_time, color: AppColor.white),
                onPressed: () {
                  // TODO: Navigate to reminders/schedule page
                },
              ),
            ],
          ),
          body: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Challenges Banner Card
                      Padding(
                        padding: paddingH12,
                        child: ChallengesBannerCard(
                          activeChallengesCount: state.activeChallengesCount,
                        ),
                      ),
                      gapH16,

                      // Month/Year Header with Adjust Checklist button
                      Padding(
                        padding: paddingH12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('MMMM yyyy').format(state.selectedDate),
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: themeColor.titleColor,
                                fontWeight: FontWeight.w600,
                                fontSize: context.titleMediumFontSize,
                              ),
                            ),
                          ],
                        ),
                      ),
                      gapH8,

                      // Date Picker Strip
                      Padding(
                        padding: paddingH12,
                        child: DatePickerStrip(
                          weekDates: state.weekDates,
                          selectedDate: state.selectedDate,
                          onDateSelected: _presenter.selectDate,
                          onPreviousWeek: _presenter.goToPreviousWeek,
                          onNextWeek: _presenter.goToNextWeek,
                          canGoNext: state.canGoNextWeek,
                        ),
                      ),
                      gapH16,

                      // Progress Header
                      Padding(
                        padding: paddingH12,
                        child: ProgressHeader(
                          completedCount: state.completedCount,
                          totalCount: state.totalCount,
                        ),
                      ),
                      gapH12,

                      // Checklist Items
                      if (state.dailySummary != null &&
                          state.dailySummary!.tasks.isNotEmpty)
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: paddingH12,
                          itemCount: state.dailySummary!.tasks.length,
                          separatorBuilder: (context, index) => gapH8,
                          itemBuilder: (context, index) {
                            final taskWithCompletion =
                                state.dailySummary!.tasks[index];
                            return ChecklistItemTile(
                              taskWithCompletion: taskWithCompletion,
                              languageCode: context.languageCode,
                              onToggle: () => _presenter.toggleTaskCompletion(
                                taskWithCompletion.task.id,
                              ),
                              onInfoTap: null,
                              onChartTap: () {
                                // TODO: Navigate to task statistics
                              },
                              onEditTap: () => _showEditTaskBottomSheet(
                                context,
                                taskWithCompletion.task,
                              ),
                              onDeleteTap: () => _showDeleteConfirmation(
                                context,
                                taskWithCompletion.task,
                              ),
                            );
                          },
                        )
                      else if (!state.isLoading)
                        Padding(
                          padding: padding16,
                          child: Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: fortyEightPx,
                                  color: themeColor.subTitleColor,
                                ),
                                gapH12,
                                Text(
                                  'No tasks for this day',
                                  style: TextStyle(
                                    color: themeColor.subTitleColor,
                                    fontSize: context.bodyMediumFontSize,
                                  ),
                                ),
                                gapH8,
                              ],
                            ),
                          ),
                        ),
                      gapH20,
                    ],
                  ),
                ),
        );
      },
    );
  }
}
