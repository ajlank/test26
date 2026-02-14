import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/services/notification/notification_channel_config.dart';
import 'package:one_ummah/core/utility/logger_utility.dart';
import 'package:one_ummah/features/prayer_time/data/services/prayer_alarm_storage_service.dart';
import 'package:one_ummah/features/prayer_time/domain/entities/prayer_alarm_settings.dart';

const String _fileName = 'PrayerAlarmSchedulerService';

/// Service to schedule and cancel prayer alarm notifications
class PrayerAlarmSchedulerService {
  final AwesomeNotifications _awesomeNotifications;
  final PrayerAlarmStorageService _storageService;

  PrayerAlarmSchedulerService({
    AwesomeNotifications? awesomeNotifications,
    required PrayerAlarmStorageService storageService,
  })  : _awesomeNotifications = awesomeNotifications ?? AwesomeNotifications(),
        _storageService = storageService;

  /// Unique notification ID for each prayer type
  int _getNotificationId(PrayerType type) {
    switch (type) {
      case PrayerType.fajr:
        return 1001;
      case PrayerType.dhuhr:
        return 1002;
      case PrayerType.asr:
        return 1003;
      case PrayerType.maghrib:
        return 1004;
      case PrayerType.isha:
        return 1005;
      default:
        return 1000;
    }
  }

  /// Pre-adhan notification ID offset
  int _getPreAdhanNotificationId(PrayerType type) {
    return _getNotificationId(type) + 100;
  }

  /// Get prayer display name
  String _getPrayerDisplayName(PrayerType type) {
    switch (type) {
      case PrayerType.fajr:
        return 'Fajr';
      case PrayerType.dhuhr:
        return 'Dhuhr';
      case PrayerType.asr:
        return 'Asr';
      case PrayerType.maghrib:
        return 'Maghrib';
      case PrayerType.isha:
        return 'Isha';
      default:
        return type.name;
    }
  }

  /// Schedule alarm for a specific prayer
  Future<void> scheduleAlarm({
    required PrayerAlarmSettings settings,
    required DateTime prayerTime,
  }) async {
    if (!settings.isEnabled) {
      await cancelAlarm(settings.prayerType);
      return;
    }

    final notificationId = _getNotificationId(settings.prayerType);
    final prayerName = _getPrayerDisplayName(settings.prayerType);

    try {
      // Cancel existing alarm first
      await _awesomeNotifications.cancel(notificationId);

      // Get custom sound source based on settings
      final soundSource = settings.notificationSound.soundSource;

      // Schedule main prayer notification
      await _awesomeNotifications.createNotification(
        content: NotificationContent(
          id: notificationId,
          channelKey: prayerNotificationChannelKey,
          title: '$prayerName Prayer Time',
          body: 'It\'s time for $prayerName prayer',
          notificationLayout: NotificationLayout.Default,
          category: NotificationCategory.Alarm,
          wakeUpScreen: true,
          fullScreenIntent: true,
          criticalAlert: true,
          customSound: soundSource,
          payload: {
            'type': 'prayer_alarm',
            'prayerType': settings.prayerType.name,
          },
        ),
        schedule: NotificationCalendar(
          hour: prayerTime.hour,
          minute: prayerTime.minute,
          second: 0,
          millisecond: 0,
          repeats: true,
          allowWhileIdle: true,
          preciseAlarm: true,
        ),
      );

      logInfoStatic(
        'Scheduled $prayerName alarm at ${prayerTime.hour}:${prayerTime.minute}',
        _fileName,
      );

      // Schedule pre-adhan reminder if enabled
      if (settings.preAdhanReminder != PreAdhanReminder.none) {
        await _schedulePreAdhanReminder(
          settings: settings,
          prayerTime: prayerTime,
        );
      }
    } catch (e) {
      logErrorStatic('Error scheduling $prayerName alarm: $e', _fileName);
    }
  }

  /// Schedule pre-adhan reminder
  Future<void> _schedulePreAdhanReminder({
    required PrayerAlarmSettings settings,
    required DateTime prayerTime,
  }) async {
    final preAdhanTime = prayerTime.subtract(
      Duration(minutes: settings.preAdhanReminder.minutes),
    );

    if (preAdhanTime.isBefore(DateTime.now())) return;

    final notificationId = _getPreAdhanNotificationId(settings.prayerType);
    final prayerName = _getPrayerDisplayName(settings.prayerType);

    try {
      await _awesomeNotifications.cancel(notificationId);

      await _awesomeNotifications.createNotification(
        content: NotificationContent(
          id: notificationId,
          channelKey: prayerNotificationChannelKey,
          title: '$prayerName Prayer Reminder',
          body:
              '$prayerName prayer in ${settings.preAdhanReminder.minutes} minutes',
          notificationLayout: NotificationLayout.Default,
          category: NotificationCategory.Reminder,
          payload: {
            'type': 'pre_adhan_reminder',
            'prayerType': settings.prayerType.name,
          },
        ),
        schedule: NotificationCalendar(
          hour: preAdhanTime.hour,
          minute: preAdhanTime.minute,
          second: 0,
          millisecond: 0,
          repeats: true,
          allowWhileIdle: true,
        ),
      );

      logInfoStatic(
        'Scheduled pre-adhan reminder for $prayerName at ${preAdhanTime.hour}:${preAdhanTime.minute}',
        _fileName,
      );
    } catch (e) {
      logErrorStatic(
        'Error scheduling pre-adhan reminder for $prayerName: $e',
        _fileName,
      );
    }
  }

  /// Cancel alarm for a specific prayer
  Future<void> cancelAlarm(PrayerType prayerType) async {
    final notificationId = _getNotificationId(prayerType);
    final preAdhanId = _getPreAdhanNotificationId(prayerType);

    try {
      await _awesomeNotifications.cancel(notificationId);
      await _awesomeNotifications.cancel(preAdhanId);

      logInfoStatic(
        'Cancelled alarm for ${prayerType.name}',
        _fileName,
      );
    } catch (e) {
      logErrorStatic('Error cancelling alarm: $e', _fileName);
    }
  }

  /// Schedule all enabled alarms based on current prayer times
  Future<void> scheduleAllAlarms(DailyPrayerTimes prayerTimes) async {
    final allSettings = _storageService.getAllAlarmSettings();

    for (final entry in allSettings.entries) {
      final prayerType = entry.key;
      final settings = entry.value;

      if (!settings.isEnabled) {
        await cancelAlarm(prayerType);
        continue;
      }

      final prayerTime = _getPrayerTimeForType(prayerTimes, prayerType);
      if (prayerTime != null) {
        await scheduleAlarm(settings: settings, prayerTime: prayerTime);
      }
    }
  }

  /// Get prayer time from DailyPrayerTimes for a specific type
  DateTime? _getPrayerTimeForType(
    DailyPrayerTimes prayerTimes,
    PrayerType type,
  ) {
    switch (type) {
      case PrayerType.fajr:
        return prayerTimes.fajr.time;
      case PrayerType.dhuhr:
        return prayerTimes.dhuhr.time;
      case PrayerType.asr:
        return prayerTimes.asr.time;
      case PrayerType.maghrib:
        return prayerTimes.maghrib.time;
      case PrayerType.isha:
        return prayerTimes.isha.time;
      default:
        return null;
    }
  }

  /// Cancel all alarms
  Future<void> cancelAllAlarms() async {
    final prayerTypes = [
      PrayerType.fajr,
      PrayerType.dhuhr,
      PrayerType.asr,
      PrayerType.maghrib,
      PrayerType.isha,
    ];

    for (final type in prayerTypes) {
      await cancelAlarm(type);
    }
  }

  /// Check if notification permission is granted
  Future<bool> isNotificationAllowed() async {
    return await _awesomeNotifications.isNotificationAllowed();
  }

  /// Request notification permission
  Future<bool> requestNotificationPermission() async {
    final isAllowed = await _awesomeNotifications.isNotificationAllowed();
    if (isAllowed) return true;

    return await _awesomeNotifications.requestPermissionToSendNotifications();
  }
}
