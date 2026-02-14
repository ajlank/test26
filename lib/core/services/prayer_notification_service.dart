import 'package:flutter/services.dart';

/// Service to control the prayer times notification bar display (Android only).
/// This notification shows prayer times in the notification panel and is dismissible.
class PrayerNotificationService {
  static const _channel = MethodChannel('com.ihadis.one_ummah/notification');

  /// Enable or disable the prayer times notification
  Future<void> setNotificationEnabled(bool enabled) async {
    try {
      await _channel.invokeMethod('setNotificationEnabled', {
        'enabled': enabled,
      });
    } on PlatformException catch (_) {
      // Silently fail on non-Android platforms or if notification not available
    }
  }

  /// Check if the prayer times notification is enabled
  Future<bool> isNotificationEnabled() async {
    try {
      final bool? enabled = await _channel.invokeMethod('isNotificationEnabled');
      return enabled ?? false;
    } on PlatformException catch (_) {
      return false;
    }
  }

  /// Show the prayer times notification (if enabled)
  Future<void> showNotification() async {
    try {
      await _channel.invokeMethod('showNotification');
    } on PlatformException catch (_) {
      // Silently fail on non-Android platforms
    }
  }

  /// Cancel/hide the prayer times notification
  Future<void> cancelNotification() async {
    try {
      await _channel.invokeMethod('cancelNotification');
    } on PlatformException catch (_) {
      // Silently fail on non-Android platforms
    }
  }

  /// Update the notification with latest prayer times (if enabled)
  Future<void> updateNotification() async {
    try {
      await _channel.invokeMethod('updateNotification');
    } on PlatformException catch (_) {
      // Silently fail on non-Android platforms
    }
  }
}
