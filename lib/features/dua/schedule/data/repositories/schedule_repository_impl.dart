import 'dart:async';
import 'package:one_ummah/features/dua/schedule/data/datasources/schedule_datasource.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_dua_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleDataSource _dataSource;

  final StreamController<List<SchedulePlanEntity>> _plansController =
      StreamController<List<SchedulePlanEntity>>.broadcast();

  final StreamController<List<ScheduleDuaEntity>> _duasController =
      StreamController<List<ScheduleDuaEntity>>.broadcast();

  ScheduleRepositoryImpl(this._dataSource) {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      final plans = await _dataSource.getSchedulePlans();
      _plansController.add(plans);
    } catch (e) {
      _plansController.addError(e);
    }
  }

  Future<void> _refreshPlans() async {
    try {
      final plans = await _dataSource.getSchedulePlans();
      _plansController.add(plans);
    } catch (e) {
      _plansController.addError(e);
    }
  }

  @override
  Stream<List<SchedulePlanEntity>> getSchedulePlans() {
    _refreshPlans();
    return _plansController.stream;
  }

  @override
  Stream<List<ScheduleDuaEntity>> getDuasByPlan(int planId) {
    _loadDuasByPlan(planId);
    return _duasController.stream;
  }

  Future<void> _loadDuasByPlan(int planId) async {
    try {
      final duas = await _dataSource.getDuasByPlan(planId);
      _duasController.add(duas);
    } catch (e) {
      _duasController.addError(e);
    }
  }

  @override
  Future<SchedulePlanEntity> createSchedulePlan(SchedulePlanEntity plan) async {
    await _dataSource.createSchedulePlan(plan);
    await _refreshPlans();

    // Get the created plan (it will have the ID)
    final createdPlan = await _dataSource.getSchedulePlanByName(plan.planName);
    return createdPlan ?? plan;
  }

  @override
  Future<void> updateSchedulePlan(SchedulePlanEntity plan) async {
    await _dataSource.updateSchedulePlan(plan);
    await _refreshPlans();
  }

  @override
  Future<void> deleteSchedulePlan(int planId) async {
    await _dataSource.deleteSchedulePlan(planId);
    await _refreshPlans();
  }

  @override
  Future<SchedulePlanEntity?> getSchedulePlanById(int planId) async {
    return await _dataSource.getSchedulePlanById(planId);
  }

  @override
  Future<SchedulePlanEntity?> getSchedulePlanByName(String planName) async {
    return await _dataSource.getSchedulePlanByName(planName);
  }

  @override
  Future<void> addDuaToPlan(int duaId, int planId) async {
    final scheduleDua = ScheduleDuaEntity(
      duaId: duaId,
      planId: planId,
      createdAt: DateTime.now(),
    );
    await _dataSource.addDuaToPlan(scheduleDua);
    await _refreshPlans();
    await _loadDuasByPlan(planId);
  }

  @override
  Future<void> removeDuaFromPlan(int duaId, int planId) async {
    await _dataSource.removeDuaFromPlan(duaId, planId);
    await _refreshPlans();
    await _loadDuasByPlan(planId);
  }

  @override
  Future<bool> isDuaInPlan(int duaId, int planId) async {
    return await _dataSource.isDuaInPlan(duaId, planId);
  }

  @override
  Future<List<SchedulePlanEntity>> getPlansForDua(int duaId) async {
    return await _dataSource.getPlansForDua(duaId);
  }

  @override
  Future<void> syncPlansToRemote() async {
    // Sync is handled by the datasource through CollectionSyncService
    // This method can be used for explicit sync triggers
  }

  @override
  Future<void> syncPlansFromRemote() async {
    // Sync is handled by the datasource through CollectionSyncService
    // This method can be used for explicit sync triggers
    await _refreshPlans();
  }

  void dispose() {
    _plansController.close();
    _duasController.close();
  }
}
