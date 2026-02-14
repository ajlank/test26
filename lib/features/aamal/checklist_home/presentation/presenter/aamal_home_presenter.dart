import 'dart:async';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/presenter/aamal_home_ui_state.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/add_task_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/delete_task_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/get_daily_tasks_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/toggle_task_completion_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/update_task_usecase.dart';

/// Presenter for the Aamal Home (Checklist) screen
class AamalHomePresenter extends BasePresenter<AamalHomeUiState>
    with CommonPresenterMixin<AamalHomeUiState> {
  final GetDailyTasksUseCase _getDailyTasksUseCase;
  final ToggleTaskCompletionUseCase _toggleTaskCompletionUseCase;
  final AddTaskUseCase _addTaskUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;

  StreamSubscription<DailyAamalSummary>? _dailySummarySubscription;

  AamalHomePresenter({
    required GetDailyTasksUseCase getDailyTasksUseCase,
    required ToggleTaskCompletionUseCase toggleTaskCompletionUseCase,
    required AddTaskUseCase addTaskUseCase,
    required UpdateTaskUseCase updateTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
  })  : _getDailyTasksUseCase = getDailyTasksUseCase,
        _toggleTaskCompletionUseCase = toggleTaskCompletionUseCase,
        _addTaskUseCase = addTaskUseCase,
        _updateTaskUseCase = updateTaskUseCase,
        _deleteTaskUseCase = deleteTaskUseCase;

  @override
  final Obs<AamalHomeUiState> uiState = Obs<AamalHomeUiState>(
    AamalHomeUiState.initial(),
  );

  @override
  AamalHomeUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    _loadDailySummary();
    _watchDailySummary();
  }

  /// Load the daily summary for the selected date
  Future<void> _loadDailySummary() async {
    await toggleLoading(loading: true);
    try {
      final summary = await _getDailyTasksUseCase(currentUiState.selectedDate);
      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        dailySummary: summary,
        isLoading: false,
      );
    } catch (e) {
      await addUserMessage('Failed to load tasks');
      await toggleLoading(loading: false);
    }
  }

  /// Watch for changes in the daily summary
  void _watchDailySummary() {
    _dailySummarySubscription?.cancel();
    _dailySummarySubscription = _getDailyTasksUseCase
        .watch(currentUiState.selectedDate)
        .listen((summary) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(dailySummary: summary);
    });
  }

  /// Select a new date
  Future<void> selectDate(DateTime date) async {
    if (isClosed) return;

    final normalizedDate = DateTime(date.year, date.month, date.day);
    final dateKey = AamalHomeUiState.dateToKey(normalizedDate);

    uiState.value = currentUiState.copyWith(
      selectedDate: normalizedDate,
      selectedDateKey: dateKey,
    );

    _watchDailySummary();
    await _loadDailySummary();
  }

  /// Navigate to the previous week
  Future<void> goToPreviousWeek() async {
    if (isClosed) return;

    final newOffset = currentUiState.currentWeekOffset - 1;
    final newWeekDates = AamalHomeUiState.getWeekDates(
      DateTime.now(),
      newOffset,
    );

    // Select the same weekday in the new week, or Monday if not available
    final currentWeekday = currentUiState.selectedDate.weekday;
    DateTime newSelectedDate = newWeekDates.firstWhere(
      (date) => date.weekday == currentWeekday,
      orElse: () => newWeekDates.first,
    );

    final dateKey = AamalHomeUiState.dateToKey(newSelectedDate);

    uiState.value = currentUiState.copyWith(
      currentWeekOffset: newOffset,
      weekDates: newWeekDates,
      selectedDate: newSelectedDate,
      selectedDateKey: dateKey,
    );

    _watchDailySummary();
    await _loadDailySummary();
  }

  /// Navigate to the next week (if allowed)
  Future<void> goToNextWeek() async {
    if (isClosed || !currentUiState.canGoNextWeek) return;

    final newOffset = currentUiState.currentWeekOffset + 1;
    final newWeekDates = AamalHomeUiState.getWeekDates(
      DateTime.now(),
      newOffset,
    );

    // Select the same weekday in the new week, or today if in current week
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);

    DateTime newSelectedDate;
    if (newOffset == 0) {
      // If returning to current week, select today
      newSelectedDate = normalizedToday;
    } else {
      // Otherwise, select the same weekday
      final currentWeekday = currentUiState.selectedDate.weekday;
      newSelectedDate = newWeekDates.firstWhere(
        (date) => date.weekday == currentWeekday,
        orElse: () => newWeekDates.first,
      );
    }

    final dateKey = AamalHomeUiState.dateToKey(newSelectedDate);

    uiState.value = currentUiState.copyWith(
      currentWeekOffset: newOffset,
      weekDates: newWeekDates,
      selectedDate: newSelectedDate,
      selectedDateKey: dateKey,
    );

    _watchDailySummary();
    await _loadDailySummary();
  }

  /// Toggle the completion status of a task
  Future<void> toggleTaskCompletion(int taskId) async {
    try {
      await _toggleTaskCompletionUseCase(
        taskId: taskId,
        dateKey: currentUiState.selectedDateKey,
      );
      // The watcher will automatically update the UI
    } catch (e) {
      await addUserMessage('Failed to update task');
    }
  }

  /// Add a new task
  Future<void> addTask({
    required String nameEn,
    required String nameBn,
  }) async {
    try {
      await _addTaskUseCase(
        nameEn: nameEn,
        nameBn: nameBn,
      );
      // Reload the daily summary to include the new task
      await _loadDailySummary();
    } catch (e) {
      await addUserMessage('Failed to add task');
    }
  }

  /// Update an existing task
  Future<void> updateTask({
    required int taskId,
    required String nameEn,
    required String nameBn,
  }) async {
    try {
      await _updateTaskUseCase(
        taskId: taskId,
        nameEn: nameEn,
        nameBn: nameBn,
      );
      // Reload the daily summary to reflect the changes
      await _loadDailySummary();
    } catch (e) {
      await addUserMessage('Failed to update task');
    }
  }

  /// Delete a task
  Future<void> deleteTask(int taskId) async {
    try {
      await _deleteTaskUseCase(taskId);
      // Reload the daily summary to remove the deleted task
      await _loadDailySummary();
    } catch (e) {
      await addUserMessage('Failed to delete task');
    }
  }

  @override
  void onClose() {
    _dailySummarySubscription?.cancel();
    super.onClose();
  }
}
