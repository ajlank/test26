import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/notification/notification_channel_config.dart';
import 'package:one_ummah/core/services/notification/notification_debug_logger.dart';
import 'package:one_ummah/core/services/notification/notification_payload_entity.dart';
import 'package:one_ummah/core/services/notification/notification_service.dart';
import 'package:one_ummah/core/utility/logger_utility.dart';

const String _fileName = 'NotificationStaticCallbacks';

/// Static callback methods for notification handling
/// These methods must be static and annotated with @pragma('vm:entry-point')
/// to work properly with background isolates
class NotificationStaticCallbacks {
  NotificationStaticCallbacks._();

  /// Called when a notification action is received (user taps notification)
  @pragma('vm:entry-point')
  static Future<void> onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    final logger = NotificationDebugLogger();
    try {
      logInfoStatic(
        'Notification action received: ${receivedAction.channelKey}',
        _fileName,
      );
      logger.logInfo(
        'onActionReceivedMethod',
        'Notification action received',
        details: {
          'id': receivedAction.id,
          'channelKey': receivedAction.channelKey,
          'buttonKeyPressed': receivedAction.buttonKeyPressed,
          'payload': receivedAction.payload,
        },
      );

      if (receivedAction.channelKey == pushNotificationChannelKey) {
        final Map<String, String?>? payloadMap = receivedAction.payload;
        if (payloadMap == null) return;

        final NotificationPayloadEntity payload = payloadMap
            .toNotificationPayload();

        try {
          final NotificationService notificationService =
              locate<NotificationService>();
          await notificationService.onNotificationClickedForPushNotification(
            payload: payload,
            actionButtonKey: receivedAction.buttonKeyPressed,
          );
        } catch (e) {
          // Service locator might not be initialized in background
          logErrorStatic('Service locator not available: $e', _fileName);
          logger.logError(
            'onActionReceivedMethod',
            'Service locator not available: $e',
          );
        }
      }
    } catch (e) {
      logErrorStatic(e, _fileName);
      logger.logError('onActionReceivedMethod', 'Error: $e');
    }
  }

  /// Called when a notification is created
  @pragma('vm:entry-point')
  static Future<void> onNotificationCreated(
    ReceivedNotification receivedNotification,
  ) async {
    logInfoStatic(
      'Notification created: ${receivedNotification.id}',
      _fileName,
    );
    final logger = NotificationDebugLogger();
    logger.logInfo(
      'onNotificationCreated',
      'Notification created',
      details: {
        'id': receivedNotification.id,
        'channelKey': receivedNotification.channelKey,
        'title': receivedNotification.title,
        'body': receivedNotification.body,
        'payload': receivedNotification.payload,
      },
    );
  }

  /// Called when a notification is displayed
  @pragma('vm:entry-point')
  static Future<void> onNotificationDisplayed(
    ReceivedNotification receivedNotification,
  ) async {
    logInfoStatic(
      'Notification displayed: ${receivedNotification.id}',
      _fileName,
    );
    final logger = NotificationDebugLogger();
    logger.logInfo(
      'onNotificationDisplayed',
      'Notification displayed to user',
      details: {
        'id': receivedNotification.id,
        'channelKey': receivedNotification.channelKey,
        'title': receivedNotification.title,
        'body': receivedNotification.body,
        'displayedAt': DateTime.now().toIso8601String(),
        'payload': receivedNotification.payload,
      },
    );
  }

  /// Called when a notification is dismissed
  @pragma('vm:entry-point')
  static Future<void> onDismissActionReceived(
    ReceivedAction receivedAction,
  ) async {
    logInfoStatic('Notification dismissed: ${receivedAction.id}', _fileName);
    final logger = NotificationDebugLogger();
    logger.logInfo(
      'onDismissActionReceived',
      'Notification dismissed by user',
      details: {
        'id': receivedAction.id,
        'channelKey': receivedAction.channelKey,
      },
    );
  }
}

/// Background message handler for Firebase Messaging
/// Must be a top-level function
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  logInfoStatic('Background message received: ${message.messageId}', _fileName);

  // The notification is automatically shown by the system
  // This handler is called to allow additional processing if needed

  final Map<String, String?> payloadMap = message.data.map(
    (key, value) => MapEntry(key, (value as Object?)?.toString()),
  );

  if (message.notification != null) {
    payloadMap['title'] = message.notification?.title;
    payloadMap['body'] = message.notification?.body;
  }

  // Log payload for debugging
  logInfoStatic('Background payload: $payloadMap', _fileName);
}
