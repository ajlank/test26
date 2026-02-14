import 'dart:async';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/notification/notification_channel_config.dart';
import 'package:one_ummah/core/services/notification/notification_debug_logger.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';
import 'package:one_ummah/features/dua/schedule/domain/services/schedule_notification_service.dart';
import 'package:one_ummah/features/notification_debug/presentation/widgets/log_entry_widget.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Debug page for testing and troubleshooting notification scheduling
class NotificationDebugPage extends StatefulWidget {
  const NotificationDebugPage({super.key});

  @override
  State<NotificationDebugPage> createState() => _NotificationDebugPageState();
}

class _NotificationDebugPageState extends State<NotificationDebugPage> {
  final NotificationDebugLogger _logger = NotificationDebugLogger();
  late final ScheduleNotificationService _scheduleNotificationService;
  final AwesomeNotifications _awesomeNotifications = AwesomeNotifications();

  List<NotificationLogEntry> _logs = [];
  final Set<int> _expandedIndices = {};
  StreamSubscription<List<NotificationLogEntry>>? _logSubscription;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scheduleNotificationService = locate<ScheduleNotificationService>();
    _logs = _logger.logs;

    // Subscribe to log stream for real-time updates
    _logSubscription = _logger.logStream.listen((logs) {
      if (mounted) {
        setState(() {
          _logs = logs;
        });
        // Auto-scroll to bottom
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
    });

    // Log page opened
    _logger.logInfo('NotificationDebugPage', 'Debug page opened');
  }

  @override
  void dispose() {
    _logSubscription?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _testImmediateNotification() async {
    _logger.logInfo(
      'NotificationDebugPage',
      'Testing immediate notification...',
    );

    try {
      final id = DateTime.now().millisecondsSinceEpoch.remainder(100000);
      final result = await _awesomeNotifications.createNotification(
        content: NotificationContent(
          id: id,
          channelKey: duaScheduleNotificationChannelKey,
          title: 'Test Notification',
          body: 'Immediate test at ${DateTime.now()}',
          payload: {
            'type': 'debug_test',
            'timestamp': DateTime.now().toIso8601String(),
          },
        ),
      );

      _logger.logInfo(
        'NotificationDebugPage',
        'Immediate notification ${result ? "created successfully" : "FAILED"}',
        details: {'notificationId': id, 'result': result},
      );
    } catch (e) {
      _logger.logError(
        'NotificationDebugPage',
        'Failed to create immediate notification: $e',
      );
    }
  }

  Future<void> _testScheduledNotification() async {
    final scheduledTime = DateTime.now().add(const Duration(minutes: 1));
    _logger.logInfo(
      'NotificationDebugPage',
      'Scheduling test notification for $scheduledTime...',
    );

    try {
      // Create a mock SchedulePlanEntity for testing
      final testPlan = SchedulePlanEntity(
        id: 999999, // Special debug ID
        planName: 'Debug Test Plan',
        duaCount: 1,
        notificationsEnabled: true,
        reminderHour: scheduledTime.hour,
        reminderMinute: scheduledTime.minute,
        isRecurring: false,
      );

      await _scheduleNotificationService.scheduleReminder(testPlan);

      _logger.logInfo(
        'NotificationDebugPage',
        'Scheduled notification created for ${scheduledTime.hour}:${scheduledTime.minute.toString().padLeft(2, '0')}',
        details: {
          'planId': testPlan.id,
          'scheduledTime': scheduledTime.toIso8601String(),
        },
      );
    } catch (e) {
      _logger.logError(
        'NotificationDebugPage',
        'Failed to schedule notification: $e',
      );
    }
  }

  Future<void> _checkPermissions() async {
    _logger.logInfo('NotificationDebugPage', 'Checking notification permissions...');

    try {
      final isAllowed = await _awesomeNotifications.isNotificationAllowed();
      _logger.logInfo(
        'NotificationDebugPage',
        'Notification permission: ${isAllowed ? "GRANTED" : "DENIED"}',
        details: {'isAllowed': isAllowed},
      );

      if (!isAllowed) {
        _logger.logWarning(
          'NotificationDebugPage',
          'Notifications are NOT allowed. This may be why notifications are not working.',
        );
      }
    } catch (e) {
      _logger.logError(
        'NotificationDebugPage',
        'Failed to check permissions: $e',
      );
    }
  }

  Future<void> _listScheduledNotifications() async {
    _logger.logInfo(
      'NotificationDebugPage',
      'Listing all scheduled notifications...',
    );

    try {
      final scheduled = await _awesomeNotifications.listScheduledNotifications();
      _logger.logInfo(
        'NotificationDebugPage',
        'Found ${scheduled.length} scheduled notification(s)',
      );

      for (int i = 0; i < scheduled.length; i++) {
        final notification = scheduled[i];
        _logger.logDebug(
          'NotificationDebugPage',
          'Scheduled #${i + 1}: ID=${notification.content?.id}, '
              'Channel=${notification.content?.channelKey}, '
              'Title="${notification.content?.title}"',
          details: {
            'id': notification.content?.id,
            'channelKey': notification.content?.channelKey,
            'title': notification.content?.title,
            'body': notification.content?.body,
            'payload': notification.content?.payload,
            'schedule': notification.schedule?.toMap(),
          },
        );
      }

      if (scheduled.isEmpty) {
        _logger.logWarning(
          'NotificationDebugPage',
          'No scheduled notifications found. If you expected some, there may be an issue with scheduling.',
        );
      }
    } catch (e) {
      _logger.logError(
        'NotificationDebugPage',
        'Failed to list scheduled notifications: $e',
      );
    }
  }

  Future<void> _cancelAllScheduled() async {
    _logger.logInfo(
      'NotificationDebugPage',
      'Cancelling all scheduled notifications...',
    );

    try {
      await _scheduleNotificationService.cancelAllScheduleNotifications();
      _logger.logInfo(
        'NotificationDebugPage',
        'All dua schedule notifications cancelled',
      );

      // Verify
      final remaining = await _awesomeNotifications.listScheduledNotifications();
      _logger.logDebug(
        'NotificationDebugPage',
        'Remaining scheduled notifications: ${remaining.length}',
      );
    } catch (e) {
      _logger.logError(
        'NotificationDebugPage',
        'Failed to cancel notifications: $e',
      );
    }
  }

  Future<void> _copyLogsToClipboard() async {
    final logsText = _logger.exportLogsAsText();
    await Clipboard.setData(ClipboardData(text: logsText));
    if (mounted) {
      context.showSnackBar('Logs copied to clipboard (${_logs.length} entries)');
    }
  }

  void _clearLogs() {
    _logger.clearLogs();
    _expandedIndices.clear();
    if (mounted) {
      context.showSnackBar('Logs cleared');
    }
  }

  void _toggleExpanded(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Notification Debug',
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: _copyLogsToClipboard,
            tooltip: 'Copy logs',
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _clearLogs,
            tooltip: 'Clear logs',
          ),
        ],
      ),
      body: Column(
        children: [
          // Action buttons section
          _buildActionButtons(context),

          // Divider
          const Divider(height: 1),

          // Log count indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Logs: ${_logs.length}',
                  style: TextStyle(
                    fontSize: context.labelSmallFontSize,
                    color: context.colors.textSecondaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  'Tap entry to expand details',
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    color: context.colors.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),

          // Log display section
          Expanded(
            child: _logs.isEmpty
                ? Center(
                    child: Text(
                      'No logs yet.\nUse the buttons above to test notifications.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        color: context.colors.textSecondaryColor,
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.only(bottom: sixteenPx),
                    itemCount: _logs.length,
                    itemBuilder: (context, index) {
                      return LogEntryWidget(
                        entry: _logs[index],
                        isExpanded: _expandedIndices.contains(index),
                        onTap: () => _toggleExpanded(index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _buildActionButton(
            context,
            icon: Icons.notifications_active,
            label: 'Immediate',
            onPressed: _testImmediateNotification,
            color: Colors.green,
          ),
          _buildActionButton(
            context,
            icon: Icons.schedule,
            label: 'Schedule (1m)',
            onPressed: _testScheduledNotification,
            color: Colors.blue,
          ),
          _buildActionButton(
            context,
            icon: Icons.security,
            label: 'Permissions',
            onPressed: _checkPermissions,
            color: Colors.orange,
          ),
          _buildActionButton(
            context,
            icon: Icons.list,
            label: 'List All',
            onPressed: _listScheduledNotifications,
            color: Colors.purple,
          ),
          _buildActionButton(
            context,
            icon: Icons.cancel,
            label: 'Cancel All',
            onPressed: _cancelAllScheduled,
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(
        label,
        style: TextStyle(fontSize: context.labelSmallFontSize),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
