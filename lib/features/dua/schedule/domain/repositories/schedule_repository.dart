import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_dua_entity.dart';

abstract class ScheduleRepository {
  /// Stream of all schedule plans
  Stream<List<SchedulePlanEntity>> getSchedulePlans();

  /// Stream of duas for a specific plan
  Stream<List<ScheduleDuaEntity>> getDuasByPlan(int planId);

  /// Create a new schedule plan
  Future<SchedulePlanEntity> createSchedulePlan(SchedulePlanEntity plan);

  /// Update an existing schedule plan
  Future<void> updateSchedulePlan(SchedulePlanEntity plan);

  /// Delete a schedule plan
  Future<void> deleteSchedulePlan(int planId);

  /// Get a schedule plan by ID
  Future<SchedulePlanEntity?> getSchedulePlanById(int planId);

  /// Get a schedule plan by name
  Future<SchedulePlanEntity?> getSchedulePlanByName(String planName);

  /// Add a dua to a plan
  Future<void> addDuaToPlan(int duaId, int planId);

  /// Remove a dua from a plan
  Future<void> removeDuaFromPlan(int duaId, int planId);

  /// Check if a dua is in a plan
  Future<bool> isDuaInPlan(int duaId, int planId);

  /// Get all plans that contain a specific dua
  Future<List<SchedulePlanEntity>> getPlansForDua(int duaId);

  /// Sync plans to remote (Firebase)
  Future<void> syncPlansToRemote();

  /// Sync plans from remote (Firebase)
  Future<void> syncPlansFromRemote();
}
