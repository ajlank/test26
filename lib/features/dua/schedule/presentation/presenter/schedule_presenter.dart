import 'dart:async';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/services/schedule_notification_service.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/get_schedule_plans_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/update_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/delete_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/add_dua_to_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/remove_dua_from_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/get_plans_for_dua_usecase.dart';
import 'schedule_ui_state.dart';

class SchedulePresenter extends BasePresenter<ScheduleUiState>
    with CommonPresenterMixin<ScheduleUiState> {
  final GetSchedulePlansUseCase _getSchedulePlansUseCase;
  final CreateSchedulePlanUseCase _createSchedulePlanUseCase;
  final UpdateSchedulePlanUseCase _updateSchedulePlanUseCase;
  final DeleteSchedulePlanUseCase _deleteSchedulePlanUseCase;
  final AddDuaToPlanUseCase _addDuaToPlanUseCase;
  final RemoveDuaFromPlanUseCase _removeDuaFromPlanUseCase;
  final GetPlansForDuaUseCase _getPlansForDuaUseCase;
  final ScheduleNotificationService _notificationService;

  StreamSubscription<List<SchedulePlanEntity>>? _plansSubscription;

  SchedulePresenter(
    this._getSchedulePlansUseCase,
    this._createSchedulePlanUseCase,
    this._updateSchedulePlanUseCase,
    this._deleteSchedulePlanUseCase,
    this._addDuaToPlanUseCase,
    this._removeDuaFromPlanUseCase,
    this._getPlansForDuaUseCase,
    this._notificationService,
  );

  @override
  final Obs<ScheduleUiState> uiState = Obs(ScheduleUiState.initial());

  @override
  ScheduleUiState get currentUiState => uiState.value;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(_onSearchChanged);
    _loadSchedulePlans();
  }

  void _onSearchChanged() {
    uiState.value = uiState.value.copyWith(searchQuery: searchController.text);
  }

  void _loadSchedulePlans() {
    _plansSubscription?.cancel();
    _plansSubscription = _getSchedulePlansUseCase.execute().listen(
      (plans) {
        uiState.value = uiState.value.copyWith(plans: plans, isLoading: false);
      },
      onError: (error) {
        uiState.value = uiState.value.copyWith(isLoading: false);
        addUserMessage('Failed to load schedule plans: $error');
      },
    );
  }

  Future<void> loadSchedulePlans() async {
    await toggleLoading(loading: true);
    _loadSchedulePlans();
  }

  Future<void> loadSchedulePlansForDua({int? duaId}) async {
    await toggleLoading(loading: true);
    try {
      Set<int> selectedIds = {};

      if (duaId != null) {
        final plansForDua = await _getPlansForDuaUseCase.execute(duaId: duaId);
        selectedIds = plansForDua.map((p) => p.id!).toSet();
      }

      uiState.value = uiState.value.copyWith(selectedPlanIds: selectedIds);
      _loadSchedulePlans();
    } catch (e) {
      await addUserMessage('Failed to load schedule plans: $e');
      await toggleLoading(loading: false);
    }
  }

  Future<SchedulePlanEntity?> createSchedulePlan({
    required BuildContext context,
    required String planName,
    bool notificationsEnabled = true,
    int? reminderHour,
    int? reminderMinute,
    bool isRecurring = false,
    List<int>? recurringDays,
  }) async {
    uiState.value = uiState.value.copyWith(isCreatingPlan: true);
    try {
      // Request notification permission if notifications are enabled
      if (notificationsEnabled && reminderHour != null && reminderMinute != null) {
        final bool isEnabled = await _notificationService.areNotificationsEnabled();
        if (!isEnabled) {
          final bool granted = await _notificationService.requestPermissions();
          if (!granted) {
            uiState.value = uiState.value.copyWith(isCreatingPlan: false);
            if (context.mounted) {
              await addUserMessage('Notification permission denied');
            }
            return null;
          }
        }
      }

      final createdPlan = await _createSchedulePlanUseCase.execute(
        planName: planName,
        notificationsEnabled: notificationsEnabled,
        reminderHour: reminderHour ?? 9,
        reminderMinute: reminderMinute ?? 0,
        isRecurring: isRecurring,
        recurringDays: recurringDays,
      );

      if (context.mounted) {
        await addUserMessage(context.l10n.schedulePlanCreated);
      }

      return createdPlan;
    } on SchedulePlanException catch (e) {
      if (context.mounted) {
        await addUserMessage(e.message);
      }
      return null;
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToCreateSchedulePlan);
      }
      return null;
    } finally {
      uiState.value = uiState.value.copyWith(isCreatingPlan: false);
    }
  }

  Future<void> updateSchedulePlan({
    required BuildContext context,
    required SchedulePlanEntity plan,
  }) async {
    uiState.value = uiState.value.copyWith(isCreatingPlan: true);
    try {
      await _updateSchedulePlanUseCase.execute(plan: plan);

      // Update notifications if enabled
      if (plan.notificationsEnabled &&
          plan.reminderHour != null &&
          plan.reminderMinute != null) {
        await _notificationService.updateReminder(plan);
      } else {
        await _notificationService.cancelReminder(plan.id!);
      }

      if (context.mounted) {
        await addUserMessage(context.l10n.schedulePlanUpdated);
      }
    } on SchedulePlanException catch (e) {
      if (context.mounted) {
        await addUserMessage(e.message);
      }
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToUpdateSchedulePlan);
      }
    } finally {
      uiState.value = uiState.value.copyWith(isCreatingPlan: false);
    }
  }

  Future<void> deleteSchedulePlan({
    required BuildContext context,
    required int planId,
  }) async {
    uiState.value = uiState.value.copyWith(isDeletingPlan: true);
    try {
      await _deleteSchedulePlanUseCase.execute(planId: planId);
      await _notificationService.cancelReminder(planId);

      if (context.mounted) {
        await addUserMessage(context.l10n.schedulePlanDeleted);
      }
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToDeleteSchedulePlan);
      }
    } finally {
      uiState.value = uiState.value.copyWith(isDeletingPlan: false);
    }
  }

  void toggleScheduleSelection(int planId) {
    final currentSelected = Set<int>.from(currentUiState.selectedPlanIds);
    if (currentSelected.contains(planId)) {
      currentSelected.remove(planId);
    } else {
      currentSelected.add(planId);
    }
    uiState.value = uiState.value.copyWith(selectedPlanIds: currentSelected);
  }

  void initializeSelectedPlans(Set<int> planIds) {
    uiState.value = uiState.value.copyWith(selectedPlanIds: planIds);
  }

  Future<void> addDuaToPlan({
    required BuildContext context,
    required int duaId,
    required SchedulePlanEntity plan,
  }) async {
    try {
      await _addDuaToPlanUseCase.execute(duaId: duaId, planId: plan.id!);

      // Reschedule notifications if needed
      if (plan.notificationsEnabled &&
          plan.reminderHour != null &&
          plan.reminderMinute != null) {
        final updatedPlan = plan.copyWith(duaCount: (plan.duaCount ?? 0) + 1);
        await _notificationService.scheduleReminder(updatedPlan);
      }

      if (context.mounted) {
        await addUserMessage(context.l10n.duaAddedToSchedule(plan.planName));
      }
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToAddDuaToSchedule);
      }
    }
  }

  Future<void> removeDuaFromPlan({
    required BuildContext context,
    required int duaId,
    required int planId,
  }) async {
    try {
      await _removeDuaFromPlanUseCase.execute(duaId: duaId, planId: planId);

      if (context.mounted) {
        await addUserMessage(context.l10n.duaRemovedFromSchedule);
      }
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToRemoveDuaFromSchedule);
      }
    }
  }

  Future<void> saveSchedulesForDua({
    required BuildContext context,
    required int duaId,
  }) async {
    try {
      final currentPlans = await _getPlansForDuaUseCase.execute(duaId: duaId);
      final currentPlanIds = currentPlans.map((p) => p.id!).toSet();
      final selectedPlanIds = currentUiState.selectedPlanIds;
      final allPlans = currentUiState.plans;

      // Plans to add (selected but not currently in)
      final plansToAdd = selectedPlanIds.difference(currentPlanIds);

      // Plans to remove (currently in but not selected)
      final plansToRemove = currentPlanIds.difference(selectedPlanIds);

      // Add to new plans
      for (final planId in plansToAdd) {
        await _addDuaToPlanUseCase.execute(duaId: duaId, planId: planId);

        // Reschedule notifications
        final plan = allPlans.firstWhere((p) => p.id == planId);
        if (plan.notificationsEnabled &&
            plan.reminderHour != null &&
            plan.reminderMinute != null) {
          final updatedPlan = plan.copyWith(duaCount: (plan.duaCount ?? 0) + 1);
          await _notificationService.scheduleReminder(updatedPlan);
        }
      }

      // Remove from unselected plans
      for (final planId in plansToRemove) {
        await _removeDuaFromPlanUseCase.execute(duaId: duaId, planId: planId);
      }

      if (context.mounted) {
        if (plansToAdd.isNotEmpty || plansToRemove.isNotEmpty) {
          await addUserMessage(context.l10n.scheduleUpdated);
        }
      }
    } catch (e) {
      if (context.mounted) {
        await addUserMessage(context.l10n.failedToUpdateSchedule);
      }
    }
  }

  Future<void> checkNotificationPermissions(BuildContext context) async {
    try {
      final bool isEnabled = await _notificationService.areNotificationsEnabled();
      if (!isEnabled && context.mounted) {
        await addUserMessage('Enable notifications for schedule reminders');
      }
    } catch (e) {
      // Silently ignore permission check errors
    }
  }

  Future<bool> requestNotificationPermissions(BuildContext context) async {
    try {
      final bool granted = await _notificationService.requestPermissions();
      if (granted && context.mounted) {
        await addUserMessage('Notification permission granted');
      } else if (!granted && context.mounted) {
        await addUserMessage('Notification permission denied');
      }
      return granted;
    } catch (e) {
      return false;
    }
  }

  String getFormattedPlanTime(SchedulePlanEntity plan) {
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

  void clearSearch() {
    searchController.clear();
  }

  @override
  void onClose() {
    _plansSubscription?.cancel();
    searchController.dispose();
    super.onClose();
  }
}
