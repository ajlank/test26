import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';

/// Use case to add a new user task
class AddTaskUseCase {
  final AamalRepository _repository;

  AddTaskUseCase({required AamalRepository repository})
      : _repository = repository;

  Future<AamalTaskEntity> call({
    required String nameEn,
    required String nameBn,
    String? descriptionEn,
    String? descriptionBn,
    int? categoryId,
  }) {
    return _repository.addTask(
      nameEn: nameEn,
      nameBn: nameBn,
      descriptionEn: descriptionEn,
      descriptionBn: descriptionBn,
      categoryId: categoryId,
    );
  }
}
