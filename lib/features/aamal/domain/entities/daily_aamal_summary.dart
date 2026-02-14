import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

/// Represents a task with its completion status for a specific date
class TaskWithCompletion extends Equatable {
  final AamalTaskEntity task;
  final AamalCompletionEntity? completion;

  const TaskWithCompletion({
    required this.task,
    this.completion,
  });

  /// Check if the task is completed
  bool get isCompleted =>
      completion?.status == CompletionStatus.completed;

  /// Check if the task is skipped
  bool get isSkipped =>
      completion?.status == CompletionStatus.skipped;

  /// Check if the task is pending
  bool get isPending =>
      completion == null || completion?.status == CompletionStatus.pending;

  @override
  List<Object?> get props => [task, completion];
}

/// Summary of aamal tasks and their completion status for a specific date
class DailyAamalSummary extends Equatable {
  final DateTime date;
  final int dateKey;
  final List<TaskWithCompletion> tasks;

  const DailyAamalSummary({
    required this.date,
    required this.dateKey,
    required this.tasks,
  });

  /// Get the total number of tasks
  int get totalTasks => tasks.length;

  /// Get the number of completed tasks
  int get completedTasks =>
      tasks.where((t) => t.isCompleted).length;

  /// Get the completion progress percentage (0.0 to 1.0)
  double get progressPercentage =>
      totalTasks > 0 ? completedTasks / totalTasks : 0.0;

  /// Create an empty summary for a specific date
  factory DailyAamalSummary.empty(DateTime date, int dateKey) {
    return DailyAamalSummary(
      date: date,
      dateKey: dateKey,
      tasks: const [],
    );
  }

  @override
  List<Object?> get props => [date, dateKey, tasks];
}
