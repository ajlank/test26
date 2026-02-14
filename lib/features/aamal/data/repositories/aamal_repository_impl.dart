import 'package:one_ummah/features/aamal/data/datasources/aamal_local_datasource.dart';
import 'package:one_ummah/features/aamal/data/mappers/aamal_mappers.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_category_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Implementation of AamalRepository
class AamalRepositoryImpl implements AamalRepository {
  final AamalLocalDataSource _localDataSource;

  AamalRepositoryImpl({required AamalLocalDataSource localDataSource})
      : _localDataSource = localDataSource;

  /// Convert a DateTime to a dateKey integer (YYYYMMDD format)
  int _dateToKey(DateTime date) {
    return date.year * 10000 + date.month * 100 + date.day;
  }

  // ========== CATEGORIES ==========

  @override
  Future<List<AamalCategoryEntity>> getAllCategories() async {
    final data = await _localDataSource.getAllCategories();
    return data.map(AamalMappers.categoryFromData).toList();
  }

  // ========== TASKS ==========

  @override
  Future<List<AamalTaskEntity>> getAllTasks() async {
    final data = await _localDataSource.getAllTasks();
    return data.map(AamalMappers.taskFromData).toList();
  }

  @override
  Future<List<AamalTaskEntity>> getEnabledTasks() async {
    final data = await _localDataSource.getEnabledTasks();
    return data.map(AamalMappers.taskFromData).toList();
  }

  @override
  Future<AamalTaskEntity?> getTaskById(int id) async {
    final data = await _localDataSource.getTaskById(id);
    if (data == null) return null;
    return AamalMappers.taskFromData(data);
  }

  @override
  Future<void> updateTaskEnabled({
    required int taskId,
    required bool enabled,
  }) {
    return _localDataSource.updateTaskEnabled(taskId, enabled);
  }

  @override
  Future<void> updateTaskReminder({
    required int taskId,
    required int? hour,
    required int? minute,
    required bool enabled,
  }) {
    return _localDataSource.updateTaskReminder(taskId, hour, minute, enabled);
  }

  @override
  Future<void> updateTaskSortOrder({
    required int taskId,
    required int sortOrder,
  }) async {
    // This could be implemented if needed for task reordering
    // For now, we'll leave it as a no-op since the datasource doesn't have this method
  }

  @override
  Future<AamalTaskEntity> addTask({
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
    int? categoryId,
  }) async {
    final taskId = await _localDataSource.insertTask(
      nameEn: nameEn,
      nameBn: nameBn,
      descriptionEn: descriptionEn,
      descriptionBn: descriptionBn,
      categoryId: categoryId,
    );
    final data = await _localDataSource.getTaskById(taskId);
    return AamalMappers.taskFromData(data!);
  }

  @override
  Future<void> updateTask({
    required int taskId,
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
  }) {
    return _localDataSource.updateTask(
      taskId: taskId,
      nameEn: nameEn,
      nameBn: nameBn,
      descriptionEn: descriptionEn,
      descriptionBn: descriptionBn,
    );
  }

  @override
  Future<void> deleteTask(int taskId) {
    return _localDataSource.deleteTask(taskId);
  }

  // ========== COMPLETIONS ==========

  @override
  Future<DailyAamalSummary> getDailySummary(DateTime date) async {
    final dateKey = _dateToKey(date);

    // Get enabled tasks
    final tasks = await getEnabledTasks();

    // Get completions for the date
    final completionData = await _localDataSource.getCompletionsForDate(dateKey);
    final completions = completionData.map(AamalMappers.completionFromData).toList();

    // Create a map of taskId to completion for quick lookup
    final completionMap = <int, AamalCompletionEntity>{};
    for (final completion in completions) {
      completionMap[completion.taskId] = completion;
    }

    // Combine tasks with their completions
    final tasksWithCompletion = tasks.map((task) {
      return TaskWithCompletion(
        task: task,
        completion: completionMap[task.id],
      );
    }).toList();

    return DailyAamalSummary(
      date: date,
      dateKey: dateKey,
      tasks: tasksWithCompletion,
    );
  }

  @override
  Future<List<AamalCompletionEntity>> getCompletionsForDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final startDateKey = _dateToKey(startDate);
    final endDateKey = _dateToKey(endDate);
    final data = await _localDataSource.getCompletionsForDateRange(
      startDateKey,
      endDateKey,
    );
    return data.map(AamalMappers.completionFromData).toList();
  }

  @override
  Future<AamalCompletionEntity> toggleTaskCompletion({
    required int taskId,
    required int dateKey,
  }) async {
    // Get current completion status
    final existingCompletion = await _localDataSource.getCompletion(taskId, dateKey);

    // Toggle between completed and pending
    final newStatus = existingCompletion != null &&
            CompletionStatus.fromInt(existingCompletion.status) ==
                CompletionStatus.completed
        ? CompletionStatus.pending
        : CompletionStatus.completed;

    await _localDataSource.upsertCompletion(taskId, dateKey, newStatus);
    final data = await _localDataSource.getCompletion(taskId, dateKey);
    return AamalMappers.completionFromData(data!);
  }

  @override
  Future<AamalCompletionEntity> setTaskCompletion({
    required int taskId,
    required int dateKey,
    required CompletionStatus status,
  }) async {
    await _localDataSource.upsertCompletion(taskId, dateKey, status);
    final data = await _localDataSource.getCompletion(taskId, dateKey);
    return AamalMappers.completionFromData(data!);
  }

  // ========== CHALLENGES ==========

  @override
  Future<List<AamalChallengeEntity>> getAllChallenges() async {
    // Get all challenges
    final challengeData = await _localDataSource.getAllChallenges();

    // Get user's joined challenges
    final userChallengeData = await _localDataSource.getUserChallenges();

    // Create a map of challengeId to user challenge for quick lookup
    final userChallengeMap = <int, DateTime>{};
    for (final uc in userChallengeData) {
      userChallengeMap[uc.challengeId] = uc.joinedAt;
    }

    // Map challenges with joined info
    return challengeData.map((data) {
      final isJoined = userChallengeMap.containsKey(data.id);
      final joinedAt = userChallengeMap[data.id];
      return AamalMappers.challengeFromData(
        data,
        isJoined: isJoined,
        joinedAt: joinedAt,
      );
    }).toList();
  }

  @override
  Future<void> joinChallenge(int challengeId) {
    return _localDataSource.joinChallenge(challengeId);
  }

  @override
  Future<void> leaveChallenge(int challengeId) {
    return _localDataSource.leaveChallenge(challengeId);
  }

  // ========== STREAMS ==========

  @override
  Stream<DailyAamalSummary> watchDailySummary(DateTime date) async* {
    final dateKey = _dateToKey(date);

    // Get enabled tasks (this doesn't change frequently, so we fetch once)
    final tasks = await getEnabledTasks();

    // Watch completions for the date
    await for (final completionData
        in _localDataSource.watchCompletionsForDate(dateKey)) {
      final completions =
          completionData.map(AamalMappers.completionFromData).toList();

      // Create a map of taskId to completion for quick lookup
      final completionMap = <int, AamalCompletionEntity>{};
      for (final completion in completions) {
        completionMap[completion.taskId] = completion;
      }

      // Combine tasks with their completions
      final tasksWithCompletion = tasks.map((task) {
        return TaskWithCompletion(
          task: task,
          completion: completionMap[task.id],
        );
      }).toList();

      yield DailyAamalSummary(
        date: date,
        dateKey: dateKey,
        tasks: tasksWithCompletion,
      );
    }
  }

  @override
  Stream<List<AamalTaskEntity>> watchEnabledTasks() {
    return _localDataSource.watchEnabledTasks().map(
          (dataList) => dataList.map(AamalMappers.taskFromData).toList(),
        );
  }
}
