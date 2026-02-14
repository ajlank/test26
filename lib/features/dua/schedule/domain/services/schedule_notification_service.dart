import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';

abstract class ScheduleNotificationService {
  Future<void> initializeNotifications();
  Future<bool> requestPermissions();
  Future<void> scheduleReminder(SchedulePlanEntity plan);
  Future<void> scheduleRecurringReminders(SchedulePlanEntity plan);
  Future<void> scheduleReminderWithPermissionCheck(SchedulePlanEntity plan);
  Future<void> cancelReminder(int planId);
  Future<void> cancelAllScheduleNotifications();
  Future<void> updateReminder(SchedulePlanEntity plan);
  Future<bool> areNotificationsEnabled();
  Future<List<int>> getAllActiveNotificationIds();
  Future<bool> isNotificationScheduled(int planId);
  Future<DateTime?> calculateNextNotificationTime(SchedulePlanEntity plan);
}
