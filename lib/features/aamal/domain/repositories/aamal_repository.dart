import 'package:one_ummah/features/aamal/domain/entities/aamal_category_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

/// Repository interface for Aamal checklist operations
abstract class AamalRepository {
  // ===== Category Operations =====

  /// Get all aamal categories
  Future<List<AamalCategoryEntity>> getAllCategories();

  // ===== Task Operations =====

  /// Get all aamal tasks
  Future<List<AamalTaskEntity>> getAllTasks();

  /// Get only enabled aamal tasks
  Future<List<AamalTaskEntity>> getEnabledTasks();

  /// Get a specific task by ID
  Future<AamalTaskEntity?> getTaskById(int taskId);

  /// Update the enabled state of a task
  Future<void> updateTaskEnabled({
    required int taskId,
    required bool enabled,
  });

  /// Update the reminder settings for a task
  Future<void> updateTaskReminder({
    required int taskId,
    required int? hour,
    required int? minute,
    required bool enabled,
  });

  /// Update the sort order of a task
  Future<void> updateTaskSortOrder({
    required int taskId,
    required int sortOrder,
  });

  /// Add a new user task
  Future<AamalTaskEntity> addTask({
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
    int? categoryId,
  });

  /// Update an existing user task
  Future<void> updateTask({
    required int taskId,
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
  });

  /// Delete a user task
  Future<void> deleteTask(int taskId);

  // ===== Completion Operations =====

  /// Get the daily summary for a specific date
  Future<DailyAamalSummary> getDailySummary(DateTime date);

  /// Get completions for a date range
  Future<List<AamalCompletionEntity>> getCompletionsForDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Toggle task completion status (cycles through pending -> completed -> skipped)
  Future<AamalCompletionEntity> toggleTaskCompletion({
    required int taskId,
    required int dateKey,
  });

  /// Set a specific completion status for a task
  Future<AamalCompletionEntity> setTaskCompletion({
    required int taskId,
    required int dateKey,
    required CompletionStatus status,
  });

  // ===== Challenge Operations =====

  /// Get all available challenges
  Future<List<AamalChallengeEntity>> getAllChallenges();

  /// Join a challenge
  Future<void> joinChallenge(int challengeId);

  /// Leave a challenge
  Future<void> leaveChallenge(int challengeId);

  // ===== Stream Operations =====

  /// Watch daily summary updates for a specific date
  Stream<DailyAamalSummary> watchDailySummary(DateTime date);

  /// Watch enabled tasks (reactive stream)
  Stream<List<AamalTaskEntity>> watchEnabledTasks();
}
