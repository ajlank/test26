import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/enums/schedule_sort_type.dart';
import 'package:one_ummah/features/dua/schedule/presentation/pages/schedule_plan_details_page.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_presenter.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_ui_state.dart';
import 'package:one_ummah/features/dua/schedule/presentation/widgets/edit_schedule_plan_bottom_sheet.dart';
import 'package:one_ummah/features/dua/schedule/presentation/widgets/schedule_plan_options_bottom_sheet.dart';
import 'package:one_ummah/features/dua/schedule/presentation/widgets/schedule_search_sort_bar.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/cards/schedule_card/schedule_card.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';
import 'package:one_ummah/shared/widgets/sort_bottom_sheet.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  late final SchedulePresenter _presenter;
  ScheduleSortType _currentSortType = ScheduleSortType.byName;

  @override
  void initState() {
    super.initState();
    _presenter = locate<SchedulePresenter>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _presenter.checkNotificationPermissions(context);
    });
  }

  List<SchedulePlanEntity> _getSortedPlans(List<SchedulePlanEntity> plans) {
    final sortedPlans = List<SchedulePlanEntity>.from(plans);

    switch (_currentSortType) {
      case ScheduleSortType.byName:
        sortedPlans.sort(
          (a, b) => a.planName.toLowerCase().compareTo(b.planName.toLowerCase()),
        );
        break;
      case ScheduleSortType.byDuaCount:
        sortedPlans.sort((a, b) => (b.duaCount ?? 0).compareTo(a.duaCount ?? 0));
        break;
      case ScheduleSortType.byScheduleTime:
        sortedPlans.sort((a, b) {
          final aTime = _getTimeInMinutes(a);
          final bTime = _getTimeInMinutes(b);
          return aTime.compareTo(bTime);
        });
        break;
    }

    return sortedPlans;
  }

  int _getTimeInMinutes(SchedulePlanEntity plan) {
    if (plan.reminderHour == null || plan.reminderMinute == null) {
      return 9999;
    }
    return plan.reminderHour! * 60 + plan.reminderMinute!;
  }

  String _getFormattedPlanTime(SchedulePlanEntity plan) {
    if (plan.notificationsEnabled &&
        plan.reminderHour != null &&
        plan.reminderMinute != null) {
      final hour = plan.reminderHour!;
      final minute = plan.reminderMinute!;
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    }
    return context.l10n.noTimeSet;
  }

  Future<void> _showSortBottomSheet() async {
    final l10n = context.l10n;
    final result = await SortBottomSheet.show<ScheduleSortType>(
      context: context,
      currentSortType: _currentSortType,
      sortOptions: [
        SortOption(value: ScheduleSortType.byName, label: l10n.sortByName),
        SortOption(
          value: ScheduleSortType.byDuaCount,
          label: l10n.sortByDuaCount,
        ),
        SortOption(
          value: ScheduleSortType.byScheduleTime,
          label: l10n.sortByScheduleTime,
        ),
      ],
    );

    if (result != null) {
      setState(() {
        _currentSortType = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return PresentableWidgetBuilder<SchedulePresenter>(
      presenter: _presenter,
      builder: () {
        final ScheduleUiState uiState = _presenter.currentUiState;
        final plans = _getSortedPlans(uiState.filteredPlans);

        return Scaffold(
          appBar: CustomAppBar(title: l10n.schedule),
          body: Column(
            children: [
              ScheduleSearchSortBar(
                controller: _presenter.searchController,
                onChanged: (_) {},
                onSortTap: _showSortBottomSheet,
              ),
              Expanded(
                child: uiState.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : plans.isEmpty
                        ? _buildEmptyState(context, uiState.searchQuery.isNotEmpty)
                        : _buildPlansList(context, plans),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isSearching) {
    final themeColor = context.colors;
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              SvgPath.icBoxSearch,
              colorFilter: ColorFilter.mode(
                themeColor.primaryColor,
                BlendMode.srcIn,
              ),
            ),
            gapH15,
            Text(
              isSearching ? l10n.noSchedulePlansFound : l10n.noSchedulePlansFound,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: themeColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (!isSearching) ...[
              gapH8,
              Text(
                l10n.scheduleDuas,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: themeColor.subTitleColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPlansList(BuildContext context, List<SchedulePlanEntity> plans) {
    final l10n = context.l10n;
    final contextColor = context.colors;

    return ListView.separated(
      padding: EdgeInsets.only(
        left: twelvePx,
        right: twelvePx,
        top: fivePx,
        bottom: sixtyPx,
      ),
      separatorBuilder: (context, index) => gapH10,
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];

        return ScheduleCard.withCustomIcon(
          scheduleName: plan.planName,
          totalDua: '${plan.duaCount ?? 0}',
          totalDuaLabel: '${l10n.totalDua}:',
          scheduleTimeLabel: '${l10n.scheduleTime}:',
          leadingIcon: SvgImage(
            SvgPath.icCalendarFill,
            color: contextColor.primaryColor,
          ),
          theme: ScheduleCardTheme(
            borderColor: contextColor.primaryColor10,
            backgroundColor: contextColor.backgroundColor,
            titleColor: contextColor.textPrimaryColor,
            iconColor: contextColor.primaryColor,
            iconBackgroundColor: contextColor.iconShadeColor,
            subtitleColor: contextColor.subTitleColor,
            moreIconColor: contextColor.subTitleColor,
          ),
          scheduleTime: _getFormattedPlanTime(plan),
          onTap: () {
            context.navigatorPush(SchedulePlanDetailsPage(plan: plan));
          },
          onMoreTap: () => _showPlanOptions(context, plan),
        );
      },
    );
  }


  Future<void> _showPlanOptions(
    BuildContext context,
    SchedulePlanEntity plan,
  ) async {
    
    final result = await SchedulePlanOptionsBottomSheet.show(context: context);
    if (result == null || !context.mounted) return;

    switch (result) {
      case SchedulePlanOptionResult.edit:
        _showEditPlanBottomSheet(context, plan);
        break;
      case SchedulePlanOptionResult.delete:
        _showDeleteConfirmation(context, plan);
        break;
    }
  }

  Future<void> _showEditPlanBottomSheet(
    BuildContext context,
    SchedulePlanEntity plan,
  ) async {
    final updatedPlan = await EditSchedulePlanBottomSheet.show(
      context: context,
      plan: plan,
      isEdit: true,
    );

    if (updatedPlan != null && context.mounted) {
      await _presenter.updateSchedulePlan(
        context: context,
        plan: updatedPlan,
      );
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    SchedulePlanEntity plan,
  ) async {
    final l10n = context.l10n;

    await RemoveDialog.show(
      context: context,
      title: l10n.deletePlan,
      description: l10n.deleteScheduleConfirmation,
      onRemove: () async {
        if (context.mounted) {
          await _presenter.deleteSchedulePlan(
            context: context,
            planId: plan.id!,
          );
        }
      },
    );
  }
}
