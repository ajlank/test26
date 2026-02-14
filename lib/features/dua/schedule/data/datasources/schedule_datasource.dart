import 'package:drift/drift.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_dua_entity.dart';

abstract class ScheduleDataSource {
  Future<void> createSchedulePlan(SchedulePlanEntity plan);
  Future<void> updateSchedulePlan(SchedulePlanEntity plan);
  Future<void> deleteSchedulePlan(int planId);
  Future<List<SchedulePlanEntity>> getSchedulePlans();
  Future<SchedulePlanEntity?> getSchedulePlanById(int planId);
  Future<SchedulePlanEntity?> getSchedulePlanByName(String planName);
  Future<void> addDuaToPlan(ScheduleDuaEntity scheduleDua);
  Future<void> removeDuaFromPlan(int duaId, int planId);
  Future<void> removeDuaFromAllPlans(int duaId);
  Future<List<ScheduleDuaEntity>> getDuasByPlan(int planId);
  Future<List<ScheduleDuaEntity>> getAllScheduleDuas();
  Future<bool> isDuaInPlan(int duaId, int planId);
  Future<List<SchedulePlanEntity>> getPlansForDua(int duaId);
}

class ScheduleDataSourceImpl implements ScheduleDataSource {
  final UserDataDatabase _database;
  final CollectionSyncService? _syncService;

  ScheduleDataSourceImpl(this._database, {CollectionSyncService? syncService})
    : _syncService = syncService;

  @override
  Future<void> createSchedulePlan(SchedulePlanEntity plan) async {
    String? formattedTime;
    if (plan.reminderHour != null && plan.reminderMinute != null) {
      final hour = plan.reminderHour!;
      final minute = plan.reminderMinute!;
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      formattedTime =
          '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    }

    final now = DateTime.now();
    final id = await _database
        .into(_database.schedulePlans)
        .insert(
          SchedulePlansCompanion(
            planName: Value(plan.planName),
            description: Value(plan.description),
            notificationEnabled: Value(plan.notificationsEnabled),
            hour: Value(plan.reminderHour ?? 9),
            minute: Value(plan.reminderMinute ?? 0),
            planTime: Value(formattedTime ?? '09:00 AM'),
            createdAt: Value(plan.createdAt ?? now),
            updatedAt: Value(now),
          ),
        );

    // Sync to Firebase
    _syncService?.pushFolder(
      FsFolder(
        id: 'sp_$id', // sp = schedule plan
        n: plan.planName,
        c: 'FF2196F3',
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> updateSchedulePlan(SchedulePlanEntity plan) async {
    String? formattedTime;
    if (plan.reminderHour != null && plan.reminderMinute != null) {
      final hour = plan.reminderHour!;
      final minute = plan.reminderMinute!;
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      formattedTime =
          '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    }

    final now = DateTime.now();
    await (_database.update(
      _database.schedulePlans,
    )..where((t) => t.id.equals(plan.id!))).write(
      SchedulePlansCompanion(
        planName: Value(plan.planName),
        description: Value(plan.description),
        notificationEnabled: Value(plan.notificationsEnabled),
        hour: Value(plan.reminderHour ?? 9),
        minute: Value(plan.reminderMinute ?? 0),
        planTime: Value(formattedTime ?? '09:00 AM'),
        updatedAt: Value(now),
      ),
    );

    // Sync to Firebase
    final existingPlan = await getSchedulePlanById(plan.id!);
    if (existingPlan != null) {
      _syncService?.pushFolder(
        FsFolder(
          id: 'sp_${plan.id}',
          n: plan.planName,
          c: 'FF2196F3',
          ca:
              existingPlan.createdAt?.millisecondsSinceEpoch ??
              now.millisecondsSinceEpoch,
          ua: now.millisecondsSinceEpoch,
        ),
      );
    }
  }

  @override
  Future<void> deleteSchedulePlan(int planId) async {
    await _database.transaction(() async {
      await (_database.delete(
        _database.scheduleDuas,
      )..where((t) => t.planId.equals(planId))).go();

      await (_database.delete(
        _database.schedulePlans,
      )..where((t) => t.id.equals(planId))).go();
    });

    // Sync deletion to Firebase
    _syncService?.deleteFolderFromCloud('sp_$planId');
  }

  @override
  Future<List<SchedulePlanEntity>> getSchedulePlans() async {
    final query = '''
      SELECT p.*, COALESCE(d.dua_count, 0) AS dua_count
      FROM schedule_plans p
      LEFT JOIN (
        SELECT plan_id, COUNT(*) AS dua_count
        FROM schedule_duas
        GROUP BY plan_id
      ) d ON p.id = d.plan_id
      ORDER BY p.created_at DESC
    ''';

    final results = await _database
        .customSelect(
          query,
          readsFrom: {_database.schedulePlans, _database.scheduleDuas},
        )
        .get();

    return results.map((row) => _mapPlanToEntity(row)).toList();
  }

  @override
  Future<SchedulePlanEntity?> getSchedulePlanById(int planId) async {
    final result = await (_database.select(
      _database.schedulePlans,
    )..where((t) => t.id.equals(planId))).getSingleOrNull();

    if (result == null) return null;

    final duaCount =
        await (_database.selectOnly(_database.scheduleDuas)
              ..addColumns([_database.scheduleDuas.id.count()])
              ..where(_database.scheduleDuas.planId.equals(planId)))
            .getSingle();

    return _mapPlanDataToEntity(
      result,
      duaCount.read(_database.scheduleDuas.id.count()) ?? 0,
    );
  }

  @override
  Future<SchedulePlanEntity?> getSchedulePlanByName(String planName) async {
    final result = await (_database.select(
      _database.schedulePlans,
    )..where((t) => t.planName.equals(planName))).getSingleOrNull();

    if (result == null) return null;

    final duaCount =
        await (_database.selectOnly(_database.scheduleDuas)
              ..addColumns([_database.scheduleDuas.id.count()])
              ..where(_database.scheduleDuas.planId.equals(result.id)))
            .getSingle();

    return _mapPlanDataToEntity(
      result,
      duaCount.read(_database.scheduleDuas.id.count()) ?? 0,
    );
  }

  @override
  Future<void> addDuaToPlan(ScheduleDuaEntity scheduleDua) async {
    final exists = await isDuaInPlan(scheduleDua.duaId, scheduleDua.planId);
    if (exists) return;

    final now = DateTime.now();
    await _database
        .into(_database.scheduleDuas)
        .insert(
          ScheduleDuasCompanion(
            duaId: Value(scheduleDua.duaId),
            planId: Value(scheduleDua.planId),
            createdAt: Value(scheduleDua.createdAt ?? now),
          ),
        );

    // Update plan's updatedAt
    await (_database.update(_database.schedulePlans)
          ..where((t) => t.id.equals(scheduleDua.planId)))
        .write(SchedulePlansCompanion(updatedAt: Value(now)));

    // Sync to Firebase
    _syncService?.pushDuaItem(
      FsDuaItem(
        d: scheduleDua.duaId,
        t: 's', // s = schedule
        c: 'FF2196F3',
        f: scheduleDua.planId.toString(),
        ca: now.millisecondsSinceEpoch,
        ua: now.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Future<void> removeDuaFromPlan(int duaId, int planId) async {
    await (_database.delete(
      _database.scheduleDuas,
    )..where((t) => t.duaId.equals(duaId) & t.planId.equals(planId))).go();

    await (_database.update(_database.schedulePlans)
          ..where((t) => t.id.equals(planId)))
        .write(SchedulePlansCompanion(updatedAt: Value(DateTime.now())));

    // Sync deletion to Firebase
    _syncService?.deleteDuaItemFromCloud(duaId, 's');
  }

  @override
  Future<void> removeDuaFromAllPlans(int duaId) async {
    await (_database.delete(
      _database.scheduleDuas,
    )..where((t) => t.duaId.equals(duaId))).go();

    // Sync deletion to Firebase
    _syncService?.deleteDuaItemFromCloud(duaId, 's');
  }

  @override
  Future<List<ScheduleDuaEntity>> getDuasByPlan(int planId) async {
    final results =
        await (_database.select(_database.scheduleDuas)
              ..where((t) => t.planId.equals(planId))
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();

    return results.map((row) => _mapDuaToEntity(row)).toList();
  }

  @override
  Future<List<ScheduleDuaEntity>> getAllScheduleDuas() async {
    final results =
        await (_database.select(_database.scheduleDuas)..orderBy([
              (t) => OrderingTerm(
                expression: t.createdAt,
                mode: OrderingMode.desc,
              ),
            ]))
            .get();

    return results.map((row) => _mapDuaToEntity(row)).toList();
  }

  @override
  Future<bool> isDuaInPlan(int duaId, int planId) async {
    final result =
        await (_database.select(_database.scheduleDuas)
              ..where((t) => t.duaId.equals(duaId) & t.planId.equals(planId)))
            .getSingleOrNull();

    return result != null;
  }

  @override
  Future<List<SchedulePlanEntity>> getPlansForDua(int duaId) async {
    final query = '''
      SELECT p.*, COALESCE(d.dua_count, 0) AS dua_count
      FROM schedule_plans p
      INNER JOIN schedule_duas sd ON p.id = sd.plan_id
      LEFT JOIN (
        SELECT plan_id, COUNT(*) AS dua_count
        FROM schedule_duas
        GROUP BY plan_id
      ) d ON p.id = d.plan_id
      WHERE sd.dua_id = ?
      ORDER BY p.created_at DESC
    ''';

    final results = await _database
        .customSelect(
          query,
          variables: [Variable<int>(duaId)],
          readsFrom: {_database.schedulePlans, _database.scheduleDuas},
        )
        .get();

    return results.map((row) => _mapPlanToEntity(row)).toList();
  }

  SchedulePlanEntity _mapPlanToEntity(QueryRow row) {
    return SchedulePlanEntity(
      id: row.read<int>('id'),
      planName: row.read<String>('plan_name'),
      description: row.readNullable<String>('description'),
      createdAt: row.read<DateTime>('created_at'),
      updatedAt: row.readNullable<DateTime>('updated_at'),
      duaCount: row.read<int>('dua_count'),
      notificationsEnabled: row.read<bool>('notification_enabled'),
      reminderHour: row.readNullable<int>('hour'),
      reminderMinute: row.readNullable<int>('minute'),
    );
  }

  SchedulePlanEntity _mapPlanDataToEntity(SchedulePlanData row, int duaCount) {
    return SchedulePlanEntity(
      id: row.id,
      planName: row.planName,
      description: row.description,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      duaCount: duaCount,
      notificationsEnabled: row.notificationEnabled,
      reminderHour: row.hour,
      reminderMinute: row.minute,
    );
  }

  ScheduleDuaEntity _mapDuaToEntity(ScheduleDuaData row) {
    return ScheduleDuaEntity(
      id: row.id,
      duaId: row.duaId,
      planId: row.planId,
      createdAt: row.createdAt,
    );
  }
}
