import 'package:flutter/material.dart';
import 'package:one_ummah/core/services/notification/notification_payload_entity.dart';

/// Abstract notification service interface
abstract class NotificationService {
  /// Initialize the notification service
  Future<void> setUp();

  /// Check if notification permission is granted
  Future<bool> isNotificationAllowed();

  /// Request notification permission
  Future<void> askNotificationPermission({
    required VoidCallback onGrantedOrSkippedForNow,
    required VoidCallback onDenied,
  });

  /// Handle notification click for push notification
  Future<void> onNotificationClickedForPushNotification({
    required NotificationPayloadEntity payload,
    String? actionButtonKey,
  });

  /// Handle app opened from notification
  Future<void> onOpenedFromNotification();

  /// Listen to Firebase push notifications
  Future<void> listenToFirebaseNotification();

  /// Get device token for FCM
  Future<void> listenToDeviceToken({
    required void Function(String) onTokenFound,
  });
}
