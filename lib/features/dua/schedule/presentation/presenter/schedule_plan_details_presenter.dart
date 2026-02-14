import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/schedule/data/datasources/schedule_datasource.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_plan_details_ui_state.dart';

class SchedulePlanDetailsPresenter
    extends BasePresenter<SchedulePlanDetailsUiState>
    with CommonPresenterMixin<SchedulePlanDetailsUiState> {
  final ScheduleDataSource _scheduleDataSource;
  final DuaRepository _duaRepository;

  SchedulePlanDetailsPresenter(this._scheduleDataSource, this._duaRepository);

  @override
  final Obs<SchedulePlanDetailsUiState> uiState = Obs(
    SchedulePlanDetailsUiState.empty(),
  );

  @override
  SchedulePlanDetailsUiState get currentUiState => uiState.value;

  /// Load all scheduled duas for a specific plan
  Future<void> loadScheduledDuas({
    required SchedulePlanEntity plan,
    required String languageCode,
  }) async {
    uiState.value = currentUiState.copyWith(
      isLoading: true,
      hasError: false,
      formattedPlanTime: _getFormattedPlanTime(plan),
    );

    try {
      // Get list of scheduled duas for this plan
      final scheduledDuaEntities = await _scheduleDataSource.getDuasByPlan(
        plan.id!,
      );

      final List<DuaEntity> duaList = [];

      // Fetch full dua details for each scheduled dua
      for (final scheduleDua in scheduledDuaEntities) {
        final dua = await _duaRepository.getDuaById(
          scheduleDua.duaId,
          languageCode: languageCode,
        );

        if (dua != null) {
          duaList.add(dua);
        }
      }

      uiState.value = currentUiState.copyWith(
        scheduledDuas: duaList,
        isLoading: false,
        hasError: false,
        formattedPlanTime: _getFormattedPlanTime(plan),
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        hasError: true,
        formattedPlanTime: _getFormattedPlanTime(plan),
      );
      await addUserMessage('Failed to load scheduled duas: $e');
    }
  }

  /// Remove a dua from the plan
  Future<void> removeDuaFromPlan({
    required BuildContext context,
    required int duaId,
    required SchedulePlanEntity plan,
  }) async {
    await executeTaskWithLoading(() async {
      try {
        await _scheduleDataSource.removeDuaFromPlan(duaId, plan.id!);

        // Remove the dua from the current list
        final updatedDuas = currentUiState.scheduledDuas
            .where((dua) => dua.id != duaId)
            .toList();

        uiState.value = currentUiState.copyWith(scheduledDuas: updatedDuas);

        if (context.mounted) {
          await addUserMessage(context.l10n.duaRemovedFromSchedule);
        }
      } catch (e) {
        if (context.mounted) {
          await addUserMessage(context.l10n.failedToRemoveDuaFromSchedule);
        }
      }
    });
  }

  /// Format plan time for display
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
    return 'No time set';
  }
}
