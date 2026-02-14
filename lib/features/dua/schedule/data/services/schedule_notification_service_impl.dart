import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:one_ummah/core/services/notification/notification_channel_config.dart';
import 'package:one_ummah/core/services/notification/notification_debug_logger.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/services/schedule_notification_service.dart';

class ScheduleNotificationServiceImpl implements ScheduleNotificationService {
  final AwesomeNotifications _awesomeNotifications;
  final NotificationDebugLogger _logger = NotificationDebugLogger();

  ScheduleNotificationServiceImpl({
    AwesomeNotifications? awesomeNotifications,
  }) : _awesomeNotifications = awesomeNotifications ?? AwesomeNotifications();

  @override
  Future<void> initializeNotifications() async {
    // Notifications are initialized by the main NotificationService
    // This method exists for interface compatibility
  }

  @override
  Future<bool> requestPermissions() async {
    return await _awesomeNotifications.requestPermissionToSendNotifications();
  }

  @override
  Future<void> scheduleReminder(SchedulePlanEntity plan) async {
    _logger.logInfo('scheduleReminder', 'Starting schedule reminder', details: {
      'planId': plan.id,
      'planName': plan.planName,
      'reminderHour': plan.reminderHour,
      'reminderMinute': plan.reminderMinute,
      'isRecurring': plan.isRecurring,
      'duaCount': plan.duaCount,
    });

    if (plan.reminderHour == null || plan.reminderMinute == null) {
      _logger.logWarning(
        'scheduleReminder',
        'Skipping: reminderHour or reminderMinute is null',
      );
      return;
    }

    if (plan.duaCount == null || plan.duaCount! <= 0) {
      _logger.logWarning(
        'scheduleReminder',
        'Skipping: duaCount is null or <= 0, cancelling existing reminder',
      );
      await cancelReminder(plan.id!);
      return;
    }

    await cancelReminder(plan.id!);

    final String timeZoneIdentifier =
        await _awesomeNotifications.getLocalTimeZoneIdentifier();
    _logger.logDebug(
      'scheduleReminder',
      'Got timezone: $timeZoneIdentifier',
    );

    // Calculate proper schedule based on whether it's repeating or one-time
    NotificationSchedule schedule;

    if (plan.isRecurring) {
      // For recurring notifications, use NotificationCalendar with repeats
      schedule = NotificationCalendar(
        hour: plan.reminderHour!,
        minute: plan.reminderMinute!,
        second: 0,
        repeats: true,
        timeZone: timeZoneIdentifier,
      );
      _logger.logDebug('scheduleReminder', 'Created recurring schedule', details: {
        'hour': plan.reminderHour,
        'minute': plan.reminderMinute,
        'repeats': true,
      });
    } else {
      // For one-time notifications, calculate the next valid time to avoid
      // scheduling in the past (which would cause the notification to not fire)
      final nextTime = await calculateNextNotificationTime(plan);
      if (nextTime == null) {
        _logger.logError(
          'scheduleReminder',
          'Failed to calculate next notification time',
        );
        return;
      }

      schedule = NotificationCalendar(
        year: nextTime.year,
        month: nextTime.month,
        day: nextTime.day,
        hour: nextTime.hour,
        minute: nextTime.minute,
        second: 0,
        repeats: false,
        timeZone: timeZoneIdentifier,
      );
      _logger.logDebug('scheduleReminder', 'Created one-time schedule', details: {
        'scheduledDateTime': nextTime.toIso8601String(),
        'year': nextTime.year,
        'month': nextTime.month,
        'day': nextTime.day,
        'hour': nextTime.hour,
        'minute': nextTime.minute,
      });
    }

    try {
      await _awesomeNotifications.createNotification(
        content: NotificationContent(
          id: plan.id!,
          channelKey: duaScheduleNotificationChannelKey,
          groupKey: duaScheduleNotificationGroupKey,
          title: 'Dua Reminder',
          body: 'Time to practice your scheduled dua: ${plan.planName}',
          payload: {
            'planName': plan.planName,
            'planId': plan.id.toString(),
            'type': 'dua_schedule',
          },
          wakeUpScreen: true,
        ),
        schedule: schedule,
      );
      _logger.logInfo(
        'scheduleReminder',
        'Notification scheduled successfully',
        details: {
          'notificationId': plan.id,
          'channelKey': duaScheduleNotificationChannelKey,
        },
      );
    } catch (e) {
      _logger.logError(
        'scheduleReminder',
        'Failed to create notification: $e',
      );
      rethrow;
    }
  }

  @override
  Future<void> scheduleRecurringReminders(SchedulePlanEntity plan) async {
    _logger.logInfo(
      'scheduleRecurringReminders',
      'Starting recurring reminders schedule',
      details: {
        'planId': plan.id,
        'planName': plan.planName,
        'isRecurring': plan.isRecurring,
        'recurringDays': plan.recurringDays,
      },
    );

    if (plan.reminderHour == null ||
        plan.reminderMinute == null ||
        !plan.isRecurring) {
      _logger.logDebug(
        'scheduleRecurringReminders',
        'Delegating to scheduleReminder (not recurring or missing time)',
      );
      await scheduleReminder(plan);
      return;
    }

    if (plan.duaCount == null || plan.duaCount! <= 0) {
      _logger.logWarning(
        'scheduleRecurringReminders',
        'Skipping: duaCount is null or <= 0',
      );
      await cancelReminder(plan.id!);
      return;
    }

    await cancelReminder(plan.id!);

    final String timeZoneIdentifier =
        await _awesomeNotifications.getLocalTimeZoneIdentifier();

    try {
      if (plan.recurringDays.isEmpty) {
        // Daily recurring
        _logger.logDebug(
          'scheduleRecurringReminders',
          'Creating daily recurring notification',
        );
        await _awesomeNotifications.createNotification(
          content: NotificationContent(
            id: plan.id!,
            channelKey: duaScheduleNotificationChannelKey,
            groupKey: duaScheduleNotificationGroupKey,
            title: 'Dua Reminder',
            body: 'Time to practice your scheduled dua: ${plan.planName}',
            payload: {
              'planName': plan.planName,
              'planId': plan.id.toString(),
              'type': 'dua_schedule',
            },
            wakeUpScreen: true,
          ),
          schedule: NotificationCalendar(
            hour: plan.reminderHour!,
            minute: plan.reminderMinute!,
            second: 0,
            repeats: true,
            timeZone: timeZoneIdentifier,
          ),
        );
        _logger.logInfo(
          'scheduleRecurringReminders',
          'Daily recurring notification created',
          details: {'notificationId': plan.id},
        );
      } else {
        // Recurring on specific days
        _logger.logDebug(
          'scheduleRecurringReminders',
          'Creating notifications for specific days: ${plan.recurringDays}',
        );
        for (int i = 0; i < plan.recurringDays.length; i++) {
          final dayOfWeek = plan.recurringDays[i];
          final notificationId = plan.id! + (i * 1000);
          await _awesomeNotifications.createNotification(
            content: NotificationContent(
              id: notificationId,
              channelKey: duaScheduleNotificationChannelKey,
              groupKey: duaScheduleNotificationGroupKey,
              title: 'Dua Reminder',
              body: 'Time to practice your scheduled dua: ${plan.planName}',
              payload: {
                'planName': plan.planName,
                'planId': plan.id.toString(),
                'type': 'dua_schedule',
              },
              wakeUpScreen: true,
            ),
            schedule: NotificationCalendar(
              hour: plan.reminderHour!,
              minute: plan.reminderMinute!,
              second: 0,
              weekday: dayOfWeek,
              repeats: true,
              timeZone: timeZoneIdentifier,
            ),
          );
          _logger.logDebug(
            'scheduleRecurringReminders',
            'Created notification for weekday $dayOfWeek',
            details: {'notificationId': notificationId, 'weekday': dayOfWeek},
          );
        }
        _logger.logInfo(
          'scheduleRecurringReminders',
          'Created ${plan.recurringDays.length} recurring notifications',
        );
      }
    } catch (e) {
      _logger.logError(
        'scheduleRecurringReminders',
        'Failed to create recurring notification: $e',
      );
      rethrow;
    }
  }

  @override
  Future<void> cancelReminder(int planId) async {
    _logger.logDebug('cancelReminder', 'Cancelling reminder', details: {
      'planId': planId,
    });

    await _awesomeNotifications.cancel(planId);
    _logger.logDebug('cancelReminder', 'Cancelled main notification: $planId');

    // Cancel any recurring day notifications
    for (int i = 0; i < 7; i++) {
      final recurringId = planId + (i * 1000);
      await _awesomeNotifications.cancel(recurringId);
    }
    _logger.logDebug(
      'cancelReminder',
      'Cancelled recurring day notifications (IDs: $planId to ${planId + 6000})',
    );
  }

  @override
  Future<void> cancelAllScheduleNotifications() async {
    _logger.logInfo(
      'cancelAllScheduleNotifications',
      'Cancelling all dua schedule notifications',
    );

    final activeNotifications =
        await _awesomeNotifications.listScheduledNotifications();
    _logger.logDebug(
      'cancelAllScheduleNotifications',
      'Found ${activeNotifications.length} total scheduled notifications',
    );

    int cancelledCount = 0;
    for (final notification in activeNotifications) {
      final payload = notification.content?.payload;
      if (payload != null && payload['type'] == 'dua_schedule') {
        await _awesomeNotifications.cancel(notification.content!.id!);
        cancelledCount++;
        _logger.logDebug(
          'cancelAllScheduleNotifications',
          'Cancelled notification ID: ${notification.content!.id}',
        );
      }
    }

    _logger.logInfo(
      'cancelAllScheduleNotifications',
      'Cancelled $cancelledCount dua schedule notification(s)',
    );
  }

  @override
  Future<void> updateReminder(SchedulePlanEntity plan) async {
    _logger.logInfo('updateReminder', 'Updating reminder', details: {
      'planId': plan.id,
      'planName': plan.planName,
      'isRecurring': plan.isRecurring,
    });

    if (plan.isRecurring) {
      _logger.logDebug(
        'updateReminder',
        'Delegating to scheduleRecurringReminders',
      );
      await scheduleRecurringReminders(plan);
    } else {
      _logger.logDebug('updateReminder', 'Delegating to scheduleReminder');
      await scheduleReminder(plan);
    }
  }

  @override
  Future<bool> areNotificationsEnabled() async {
    return await _awesomeNotifications.isNotificationAllowed();
  }

  @override
  Future<void> scheduleReminderWithPermissionCheck(
    SchedulePlanEntity plan,
  ) async {
    if (plan.reminderHour == null || plan.reminderMinute == null) return;

    if (plan.duaCount == null || plan.duaCount! <= 0) {
      throw Exception(
        'Cannot schedule reminder for empty plan. Please add at least one dua to "${plan.planName}".',
      );
    }

    final bool isEnabled = await areNotificationsEnabled();
    if (!isEnabled) {
      final bool granted = await requestPermissions();
      if (!granted) {
        throw Exception(
          'Notification permissions are required to schedule reminders.',
        );
      }
    }

    if (plan.isRecurring) {
      await scheduleRecurringReminders(plan);
    } else {
      await scheduleReminder(plan);
    }
  }

  @override
  Future<List<int>> getAllActiveNotificationIds() async {
    final activeNotifications =
        await _awesomeNotifications.listScheduledNotifications();
    return activeNotifications
        .where((notification) {
          final payload = notification.content?.payload;
          return payload != null && payload['type'] == 'dua_schedule';
        })
        .map((notification) => notification.content?.id)
        .where((id) => id != null)
        .cast<int>()
        .toList();
  }

  @override
  Future<DateTime?> calculateNextNotificationTime(
    SchedulePlanEntity plan,
  ) async {
    _logger.logDebug(
      'calculateNextNotificationTime',
      'Calculating next notification time',
      details: {
        'planId': plan.id,
        'reminderHour': plan.reminderHour,
        'reminderMinute': plan.reminderMinute,
        'isRecurring': plan.isRecurring,
        'recurringDays': plan.recurringDays,
      },
    );

    if (plan.reminderHour == null || plan.reminderMinute == null) {
      _logger.logWarning(
        'calculateNextNotificationTime',
        'Returning null: reminderHour or reminderMinute is null',
      );
      return null;
    }

    final now = DateTime.now();
    var nextNotification = DateTime(
      now.year,
      now.month,
      now.day,
      plan.reminderHour!,
      plan.reminderMinute!,
    );

    _logger.logDebug(
      'calculateNextNotificationTime',
      'Initial calculation',
      details: {
        'now': now.toIso8601String(),
        'initialNextNotification': nextNotification.toIso8601String(),
        'isInPast': nextNotification.isBefore(now),
      },
    );

    if (nextNotification.isBefore(now)) {
      if (plan.isRecurring && plan.recurringDays.isNotEmpty) {
        int currentWeekday = now.weekday;
        int? nextWeekday;

        for (int day in plan.recurringDays) {
          if (day > currentWeekday) {
            nextWeekday = day;
            break;
          }
        }

        if (nextWeekday == null && plan.recurringDays.isNotEmpty) {
          nextWeekday = plan.recurringDays.first;
          nextNotification = nextNotification.add(const Duration(days: 7));
        }

        if (nextWeekday != null) {
          int daysToAdd = nextWeekday - currentWeekday;
          if (daysToAdd <= 0) daysToAdd += 7;
          nextNotification = nextNotification.add(Duration(days: daysToAdd));
        }

        _logger.logDebug(
          'calculateNextNotificationTime',
          'Adjusted for recurring days',
          details: {
            'currentWeekday': currentWeekday,
            'nextWeekday': nextWeekday,
          },
        );
      } else {
        nextNotification = nextNotification.add(const Duration(days: 1));
        _logger.logDebug(
          'calculateNextNotificationTime',
          'Added 1 day (notification was in past)',
        );
      }
    }

    _logger.logInfo(
      'calculateNextNotificationTime',
      'Final next notification time: ${nextNotification.toIso8601String()}',
      details: {
        'nextNotification': nextNotification.toIso8601String(),
      },
    );

    return nextNotification;
  }

  @override
  Future<bool> isNotificationScheduled(int planId) async {
    _logger.logDebug(
      'isNotificationScheduled',
      'Checking if notification is scheduled',
      details: {'planId': planId},
    );

    final activeIds = await getAllActiveNotificationIds();
    final isScheduled = activeIds.contains(planId) ||
        activeIds.any((id) => id >= planId && id < planId + 7000);

    _logger.logDebug(
      'isNotificationScheduled',
      'Result: $isScheduled',
      details: {
        'planId': planId,
        'activeIds': activeIds,
        'isScheduled': isScheduled,
      },
    );

    return isScheduled;
  }
}
