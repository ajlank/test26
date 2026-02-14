import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Use case to toggle task completion status
class ToggleTaskCompletionUseCase {
  final AamalRepository _repository;

  ToggleTaskCompletionUseCase({required AamalRepository repository})
      : _repository = repository;

  Future<AamalCompletionEntity> call({
    required int taskId,
    required int dateKey,
  }) {
    return _repository.toggleTaskCompletion(
      taskId: taskId,
      dateKey: dateKey,
    );
  }
}
