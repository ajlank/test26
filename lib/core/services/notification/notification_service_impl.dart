import 'dart:io';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/notification/notification_payload_entity.dart';
import 'package:one_ummah/core/services/notification/notification_service.dart';
import 'package:one_ummah/core/services/notification/notification_channel_config.dart';
import 'package:one_ummah/core/services/notification/notification_static_callbacks.dart';
import 'package:one_ummah/core/utility/logger_utility.dart';

const String _fileName = 'NotificationServiceImpl';

/// Implementation of NotificationService using Firebase Messaging and AwesomeNotifications
class NotificationServiceImpl implements NotificationService {
  final AwesomeNotifications _awesomeNotifications;
  final FirebaseMessaging _firebaseMessaging;
  // ignore: unused_field - Reserved for future use (device token caching)
  final LocalCacheService _cacheService;

  bool _isInitialized = false;
  bool _listenToDeviceTokenCalled = false;
  String? _inMemoryDeviceToken;

  NotificationServiceImpl({
    AwesomeNotifications? awesomeNotifications,
    FirebaseMessaging? firebaseMessaging,
    required LocalCacheService localCacheService,
  }) : _awesomeNotifications = awesomeNotifications ?? AwesomeNotifications(),
       _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance,
       _cacheService = localCacheService;

  @override
  Future<void> setUp() async {
    if (_isInitialized) return;

    try {
      // Initialize AwesomeNotifications with channels
      final bool initialized = await _awesomeNotifications.initialize(
        notificationIconSource,
        initialNotificationChannels,
        debug: kDebugMode,
      );

      if (!initialized) {
        logErrorStatic('Failed to initialize AwesomeNotifications', _fileName);
        return;
      }

      // Set notification listeners
      _awesomeNotifications.setListeners(
        onActionReceivedMethod:
            NotificationStaticCallbacks.onActionReceivedMethod,
        onNotificationCreatedMethod:
            NotificationStaticCallbacks.onNotificationCreated,
        onNotificationDisplayedMethod:
            NotificationStaticCallbacks.onNotificationDisplayed,
        onDismissActionReceivedMethod:
            NotificationStaticCallbacks.onDismissActionReceived,
      );

      _isInitialized = true;
      logInfoStatic('NotificationService initialized successfully', _fileName);
    } catch (e) {
      logErrorStatic(e, _fileName);
    }
  }

  @override
  Future<bool> isNotificationAllowed() async {
    return await _awesomeNotifications.isNotificationAllowed();
  }

  @override
  Future<void> askNotificationPermission({
    required VoidCallback onGrantedOrSkippedForNow,
    required VoidCallback onDenied,
  }) async {
    final bool isAllowed = await isNotificationAllowed();

    if (isAllowed) {
      onGrantedOrSkippedForNow();
      return;
    }

    final bool userAuthorized = await _awesomeNotifications
        .requestPermissionToSendNotifications();

    if (userAuthorized) {
      onGrantedOrSkippedForNow();
    } else {
      onDenied();
    }
  }

  @override
  Future<void> listenToDeviceToken({
    required void Function(String) onTokenFound,
  }) async {
    // Prevent multiple calls
    if (_listenToDeviceTokenCalled) return;
    _listenToDeviceTokenCalled = true;

    // Get APNS token on iOS (required for iOS 13+)
    if (Platform.isIOS) {
      String? apnsToken = await _firebaseMessaging.getAPNSToken();
      if (apnsToken == null) {
        await Future.delayed(const Duration(seconds: 3));
        apnsToken = await _firebaseMessaging.getAPNSToken();
      }
      logInfoStatic(
        'APNS Token: ${apnsToken != null ? 'obtained' : 'null'}',
        _fileName,
      );
    }

    try {
      // Get FCM device token
      _inMemoryDeviceToken ??= await _firebaseMessaging.getToken();
      if (_inMemoryDeviceToken != null) {
        onTokenFound(_inMemoryDeviceToken!);
        logInfoStatic('FCM Token obtained', _fileName);
      }
    } catch (e) {
      logErrorStatic(e, _fileName);
    }

    // Listen for token refresh events
    _firebaseMessaging.onTokenRefresh.listen((String? token) {
      if (token != null) {
        _inMemoryDeviceToken = token;
        onTokenFound(token);
        logInfoStatic('FCM Token refreshed', _fileName);
      }
    });
  }

  @override
  Future<void> listenToFirebaseNotification() async {
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      logInfoStatic(
        'Foreground message received: ${message.messageId}',
        _fileName,
      );

      final Map<String, String?> payloadMap = message.data.map(
        (key, value) => MapEntry(key, (value as Object?)?.toString()),
      );

      // Add notification title and body if available
      if (message.notification != null) {
        payloadMap['title'] = message.notification?.title;
        payloadMap['body'] = message.notification?.body;
      }

      final NotificationPayloadEntity payload = payloadMap
          .toNotificationPayload();

      // Show local notification
      await _showLocalNotification(payload, message);
    });

    // Handle notification tapped when app is in background/terminated
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      logInfoStatic(
        'Background message opened: ${message.messageId}',
        _fileName,
      );
      await _handleBackgroundNotification(message);
    });
  }

  Future<void> _showLocalNotification(
    NotificationPayloadEntity payload,
    RemoteMessage message,
  ) async {
    try {
      await _awesomeNotifications.createNotification(
        content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: pushNotificationChannelKey,
          title: payload.title,
          body: payload.body,
          payload: message.data.map(
            (key, value) => MapEntry(key, value?.toString()),
          ),
          notificationLayout: payload.headerImageUrl != null
              ? NotificationLayout.BigPicture
              : NotificationLayout.Default,
          bigPicture: payload.headerImageUrl,
        ),
      );
    } catch (e) {
      logErrorStatic(e, _fileName);
    }
  }

  Future<void> _handleBackgroundNotification(RemoteMessage message) async {
    final Map<String, String?> payloadMap = message.data.map(
      (key, value) => MapEntry(key, (value as Object?)?.toString()),
    );

    if (message.notification != null) {
      payloadMap['title'] = message.notification?.title;
      payloadMap['body'] = message.notification?.body;
    }

    final NotificationPayloadEntity payload = payloadMap
        .toNotificationPayload();
    await onNotificationClickedForPushNotification(
      payload: payload,
      actionButtonKey: null,
    );
  }

  @override
  Future<void> onNotificationClickedForPushNotification({
    required NotificationPayloadEntity payload,
    String? actionButtonKey,
  }) async {
    try {
      logInfoStatic('Notification clicked: ${payload.title}', _fileName);

      // Handle link opening
      if (payload.openInBrowser && payload.link != null) {
        // TODO: Implement URL launcher
        logInfoStatic('Opening link: ${payload.link}', _fileName);
        return;
      }

      // Handle ayah navigation
      if (payload.isAyah && payload.surahId != null && payload.ayahId != null) {
        // TODO: Navigate to Quran page
        logInfoStatic(
          'Navigate to Surah ${payload.surahId}, Ayah ${payload.ayahId}',
          _fileName,
        );
        return;
      }

      // Default: Show notification content or navigate to home
      logInfoStatic(
        'Default notification handling for: ${payload.title}',
        _fileName,
      );
    } catch (e) {
      logErrorStatic(e, _fileName);
    }
  }

  @override
  Future<void> onOpenedFromNotification() async {
    try {
      // Check for initial notification action (app opened from terminated state)
      final ReceivedAction? receivedAction = await _awesomeNotifications
          .getInitialNotificationAction();

      if (receivedAction == null) return;

      logInfoStatic(
        'App opened from notification: ${receivedAction.channelKey}',
        _fileName,
      );

      if (receivedAction.channelKey == pushNotificationChannelKey) {
        final Map<String, String?>? payloadMap = receivedAction.payload;
        if (payloadMap == null) return;

        final NotificationPayloadEntity payload = payloadMap
            .toNotificationPayload();
        await onNotificationClickedForPushNotification(
          payload: payload,
          actionButtonKey: receivedAction.buttonKeyPressed,
        );
      }
    } catch (e) {
      logErrorStatic(e, _fileName);
    }
  }
}
