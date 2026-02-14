import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';

class GetPlansForDuaUseCase {
  final ScheduleRepository _repository;

  GetPlansForDuaUseCase(this._repository);

  Future<List<SchedulePlanEntity>> execute({required int duaId}) async {
    try {
      return await _repository.getPlansForDua(duaId);
    } catch (e) {
      if (e is SchedulePlanException) rethrow;
      throw SchedulePlanException('Failed to get plans for dua: $e');
    }
  }
}
