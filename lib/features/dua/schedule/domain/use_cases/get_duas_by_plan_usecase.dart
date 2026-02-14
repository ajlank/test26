import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_dua_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';

class GetDuasByPlanUseCase {
  final ScheduleRepository _repository;

  GetDuasByPlanUseCase(this._repository);

  Stream<List<ScheduleDuaEntity>> execute({required int planId}) {
    return _repository.getDuasByPlan(planId);
  }
}
