import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';

class GetSchedulePlansUseCase {
  final ScheduleRepository _repository;

  GetSchedulePlansUseCase(this._repository);

  Stream<List<SchedulePlanEntity>> execute() {
    return _repository.getSchedulePlans();
  }
}
