import 'package:drift/drift.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

/// Local data source for Aamal checklist using Drift database
class AamalLocalDataSource {
  final UserDataDatabase _database;

  AamalLocalDataSource({required UserDataDatabase database})
      : _database = database;

  // ========== CATEGORIES ==========

  /// Get all categories ordered by sort order
  Future<List<AamalCategoryData>> getAllCategories() {
    return (_database.select(_database.aamalCategories)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  // ========== TASKS ==========

  /// Get all tasks ordered by category and sort order
  Future<List<AamalTaskData>> getAllTasks() {
    return (_database.select(_database.aamalTasks)
          ..orderBy([
            (t) => OrderingTerm.asc(t.categoryId),
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .get();
  }

  /// Get only enabled tasks ordered by category and sort order
  Future<List<AamalTaskData>> getEnabledTasks() {
    return (_database.select(_database.aamalTasks)
          ..where((t) => t.isEnabled.equals(true))
          ..orderBy([
            (t) => OrderingTerm.asc(t.categoryId),
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .get();
  }

  /// Get a specific task by ID
  Future<AamalTaskData?> getTaskById(int id) {
    return (_database.select(_database.aamalTasks)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Update task enabled status
  Future<void> updateTaskEnabled(int taskId, bool enabled) {
    return (_database.update(_database.aamalTasks)
          ..where((t) => t.id.equals(taskId)))
        .write(AamalTasksCompanion(isEnabled: Value(enabled)));
  }

  /// Update task reminder settings
  Future<void> updateTaskReminder(
    int taskId,
    int? hour,
    int? minute,
    bool enabled,
  ) {
    return (_database.update(_database.aamalTasks)
          ..where((t) => t.id.equals(taskId)))
        .write(AamalTasksCompanion(
      reminderHour: Value(hour),
      reminderMinute: Value(minute),
      reminderEnabled: Value(enabled),
    ));
  }

  /// Get the next sort order for new tasks
  Future<int> getNextSortOrder() async {
    final result = await (_database.selectOnly(_database.aamalTasks)
          ..addColumns([_database.aamalTasks.sortOrder.max()]))
        .getSingleOrNull();
    final maxOrder = result?.read(_database.aamalTasks.sortOrder.max());
    return (maxOrder ?? -1) + 1;
  }

  /// Insert a new user task
  Future<int> insertTask({
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
    int? categoryId,
    int recurrenceType = 0,
    int? sortOrder,
  }) async {
    final order = sortOrder ?? await getNextSortOrder();
    return _database.into(_database.aamalTasks).insert(
          AamalTasksCompanion.insert(
            categoryId: Value(categoryId),
            nameEn: nameEn,
            nameBn: nameBn,
            descriptionEn: Value(descriptionEn),
            descriptionBn: Value(descriptionBn),
            recurrenceType: Value(recurrenceType),
            isSystem: const Value(false),
            isEnabled: const Value(true),
            sortOrder: Value(order),
            createdAt: DateTime.now(),
          ),
        );
  }

  /// Update an existing user task
  Future<void> updateTask({
    required int taskId,
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
  }) {
    return (_database.update(_database.aamalTasks)
          ..where((t) => t.id.equals(taskId)))
        .write(AamalTasksCompanion(
      nameEn: Value(nameEn),
      nameBn: Value(nameBn),
      descriptionEn: Value(descriptionEn),
      descriptionBn: Value(descriptionBn),
    ));
  }

  /// Delete a user task (only non-system tasks can be deleted)
  Future<void> deleteTask(int taskId) async {
    // First delete associated completions
    await (_database.delete(_database.aamalCompletions)
          ..where((t) => t.taskId.equals(taskId)))
        .go();
    // Then delete the task
    await (_database.delete(_database.aamalTasks)
          ..where((t) => t.id.equals(taskId) & t.isSystem.equals(false)))
        .go();
  }

  /// Watch all enabled tasks (reactive stream)
  Stream<List<AamalTaskData>> watchEnabledTasks() {
    return (_database.select(_database.aamalTasks)
          ..where((t) => t.isEnabled.equals(true))
          ..orderBy([
            (t) => OrderingTerm.asc(t.categoryId),
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .watch();
  }

  // ========== COMPLETIONS ==========

  /// Get all completions for a specific date
  Future<List<AamalCompletionData>> getCompletionsForDate(int dateKey) {
    return (_database.select(_database.aamalCompletions)
          ..where((t) => t.dateKey.equals(dateKey)))
        .get();
  }

  /// Get completions for a date range
  Future<List<AamalCompletionData>> getCompletionsForDateRange(
    int startDateKey,
    int endDateKey,
  ) {
    return (_database.select(_database.aamalCompletions)
          ..where((t) => t.dateKey.isBetweenValues(startDateKey, endDateKey)))
        .get();
  }

  /// Get a specific completion by task ID and date key
  Future<AamalCompletionData?> getCompletion(int taskId, int dateKey) {
    return (_database.select(_database.aamalCompletions)
          ..where((t) => t.taskId.equals(taskId) & t.dateKey.equals(dateKey)))
        .getSingleOrNull();
  }

  /// Insert or update a completion record
  Future<void> upsertCompletion(
    int taskId,
    int dateKey,
    CompletionStatus status,
  ) async {
    final existing = await getCompletion(taskId, dateKey);
    final now = DateTime.now();

    if (existing != null) {
      // Update existing completion
      await (_database.update(_database.aamalCompletions)
            ..where((t) => t.id.equals(existing.id)))
          .write(AamalCompletionsCompanion(
        status: Value(status.value),
        completedAt:
            Value(status == CompletionStatus.completed ? now : null),
      ));
    } else {
      // Insert new completion
      await _database.into(_database.aamalCompletions).insert(
            AamalCompletionsCompanion.insert(
              taskId: taskId,
              dateKey: dateKey,
              status: Value(status.value),
              completedAt:
                  Value(status == CompletionStatus.completed ? now : null),
              createdAt: now,
            ),
          );
    }
  }

  /// Watch completions for a specific date (reactive stream)
  Stream<List<AamalCompletionData>> watchCompletionsForDate(int dateKey) {
    return (_database.select(_database.aamalCompletions)
          ..where((t) => t.dateKey.equals(dateKey)))
        .watch();
  }

  // ========== CHALLENGES ==========

  /// Get all active challenges
  Future<List<AamalChallengeData>> getAllChallenges() {
    return (_database.select(_database.aamalChallenges)
          ..where((t) => t.isActive.equals(true)))
        .get();
  }

  /// Get user's joined challenges
  Future<List<AamalUserChallengeData>> getUserChallenges() {
    return (_database.select(_database.aamalUserChallenges)
          ..where((t) => t.isActive.equals(true)))
        .get();
  }

  /// Join a challenge
  Future<void> joinChallenge(int challengeId) async {
    await _database.into(_database.aamalUserChallenges).insert(
          AamalUserChallengesCompanion.insert(
            challengeId: challengeId,
            joinedAt: DateTime.now(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  /// Leave a challenge
  Future<void> leaveChallenge(int challengeId) {
    return (_database.delete(_database.aamalUserChallenges)
          ..where((t) => t.challengeId.equals(challengeId)))
        .go();
  }
}
