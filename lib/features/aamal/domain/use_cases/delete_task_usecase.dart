import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Use case to delete a user task
class DeleteTaskUseCase {
  final AamalRepository _repository;

  DeleteTaskUseCase({required AamalRepository repository})
      : _repository = repository;

  Future<void> call(int taskId) {
    return _repository.deleteTask(taskId);
  }
}
