import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

/// Package name for notification channels
const String packageName = 'com.ihadis.one_ummah';

/// Notification icon source
const String notificationIconSource =
    'resource://drawable/res_notification_icon';

/// Push notification channel configuration
const String pushNotificationChannelKey = '${packageName}_push_notification';
const String pushNotificationChannelName = 'Push Notifications';
const String pushNotificationChannelDescription =
    'Receive important updates and announcements';

/// Daily reminder notification channel configuration
const String dailyNotificationChannelKey = '${packageName}_daily_notification';
const String dailyNotificationChannelName = 'Daily Reminders';
const String dailyNotificationChannelDescription =
    'Daily Islamic reminders and notifications';

/// Prayer time notification channel configuration
const String prayerNotificationChannelKey =
    '${packageName}_prayer_notification';
const String prayerNotificationChannelName = 'Prayer Time Notifications';
const String prayerNotificationChannelDescription =
    'Prayer time alerts and reminders';

/// Dua schedule notification channel configuration
const String duaScheduleNotificationChannelKey =
    '${packageName}_dua_schedule_notification';
const String duaScheduleNotificationChannelName = 'Dua Schedule Reminders';
const String duaScheduleNotificationChannelDescription =
    'Reminders for your scheduled duas';
const String duaScheduleNotificationGroupKey =
    '${packageName}_dua_schedule_group';

/// Default primary color for notifications
const Color notificationPrimaryColor = Color(0xFF1B7D4E);

/// Initial notification channels for the app
final List<NotificationChannel> initialNotificationChannels = [
  NotificationChannel(
    channelKey: pushNotificationChannelKey,
    channelName: pushNotificationChannelName,
    channelDescription: pushNotificationChannelDescription,
    defaultColor: notificationPrimaryColor,
    ledColor: notificationPrimaryColor,
    importance: NotificationImportance.High,
    playSound: true,
    enableVibration: true,
    enableLights: true,
  ),
  NotificationChannel(
    channelKey: dailyNotificationChannelKey,
    channelName: dailyNotificationChannelName,
    channelDescription: dailyNotificationChannelDescription,
    defaultColor: notificationPrimaryColor,
    ledColor: notificationPrimaryColor,
    importance: NotificationImportance.High,
    playSound: true,
    enableVibration: true,
    enableLights: true,
  ),
  NotificationChannel(
    channelKey: prayerNotificationChannelKey,
    channelName: prayerNotificationChannelName,
    channelDescription: prayerNotificationChannelDescription,
    defaultColor: notificationPrimaryColor,
    ledColor: notificationPrimaryColor,
    importance: NotificationImportance.Max,
    playSound: true,
    enableVibration: true,
    enableLights: true,
    criticalAlerts: true,
    defaultRingtoneType: DefaultRingtoneType.Alarm,
    soundSource: 'resource://raw/adhan_madina',
  ),
  NotificationChannel(
    channelKey: duaScheduleNotificationChannelKey,
    channelName: duaScheduleNotificationChannelName,
    channelDescription: duaScheduleNotificationChannelDescription,
    channelGroupKey: duaScheduleNotificationGroupKey,
    defaultColor: notificationPrimaryColor,
    ledColor: notificationPrimaryColor,
    importance: NotificationImportance.High,
    playSound: true,
    enableVibration: true,
    enableLights: true,
  ),
];

/// Notification action types
enum PushNotificationActions { readMore, openLink, ayah }

enum LocalNotificationActions { read, share, bookmark }
