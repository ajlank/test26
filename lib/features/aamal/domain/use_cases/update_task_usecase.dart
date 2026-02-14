import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Use case to update an existing user task
class UpdateTaskUseCase {
  final AamalRepository _repository;

  UpdateTaskUseCase({required AamalRepository repository})
      : _repository = repository;

  Future<void> call({
    required int taskId,
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
  }) {
    return _repository.updateTask(
      taskId: taskId,
      nameEn: nameEn,
      nameBn: nameBn,
      descriptionEn: descriptionEn,
      descriptionBn: descriptionBn,
    );
  }
}
