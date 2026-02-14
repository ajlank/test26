import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';

/// Represents a completion record for an aamal task on a specific date
class AamalCompletionEntity extends Equatable {
  final int? id;
  final int taskId;
  final int dateKey;
  final CompletionStatus status;
  final DateTime? completedAt;

  const AamalCompletionEntity({
    this.id,
    required this.taskId,
    required this.dateKey,
    this.status = CompletionStatus.pending,
    this.completedAt,
  });

  /// Check if the task is completed
  bool get isCompleted => status == CompletionStatus.completed;

  AamalCompletionEntity copyWith({
    int? id,
    int? taskId,
    int? dateKey,
    CompletionStatus? status,
    DateTime? completedAt,
  }) {
    return AamalCompletionEntity(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      dateKey: dateKey ?? this.dateKey,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [id, taskId, dateKey, status, completedAt];
}
