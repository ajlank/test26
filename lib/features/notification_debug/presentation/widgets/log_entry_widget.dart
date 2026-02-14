import 'package:flutter/material.dart';
import 'package:one_ummah/core/services/notification/notification_debug_logger.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Widget to display a single notification log entry
class LogEntryWidget extends StatelessWidget {
  final NotificationLogEntry entry;
  final bool isExpanded;
  final VoidCallback? onTap;

  const LogEntryWidget({
    super.key,
    required this.entry,
    this.isExpanded = false,
    this.onTap,
  });

  Color _getLevelColor(NotificationLogLevel level) {
    switch (level) {
      case NotificationLogLevel.info:
        return Colors.green.shade700;
      case NotificationLogLevel.debug:
        return Colors.blue.shade700;
      case NotificationLogLevel.warning:
        return Colors.orange.shade700;
      case NotificationLogLevel.error:
        return Colors.red.shade700;
    }
  }

  Color _getLevelBackgroundColor(NotificationLogLevel level) {
    switch (level) {
      case NotificationLogLevel.info:
        return Colors.green.shade50;
      case NotificationLogLevel.debug:
        return Colors.blue.shade50;
      case NotificationLogLevel.warning:
        return Colors.orange.shade50;
      case NotificationLogLevel.error:
        return Colors.red.shade50;
    }
  }

  @override
  Widget build(BuildContext context) {
    final levelColor = _getLevelColor(entry.level);
    final backgroundColor = _getLevelBackgroundColor(entry.level);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: levelColor.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row: timestamp, level, source
            Row(
              children: [
                // Timestamp
                Text(
                  entry.formattedTimestamp,
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    fontFamily: 'monospace',
                    color: context.colors.textSecondaryColor,
                  ),
                ),
                const SizedBox(width: 8),
                // Level badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: levelColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    entry.levelString,
                    style: TextStyle(
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Source
                Expanded(
                  child: Text(
                    entry.source,
                    style: TextStyle(
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: FontWeight.w600,
                      color: levelColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Expand indicator if has details
                if (entry.details != null && entry.details!.isNotEmpty)
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 16,
                    color: context.colors.textSecondaryColor,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            // Message
            Text(
              entry.message,
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                color: context.colors.textPrimaryColor,
              ),
            ),
            // Details (if expanded and available)
            if (isExpanded &&
                entry.details != null &&
                entry.details!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: context.colors.cardColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _formatDetails(entry.details!),
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    fontFamily: 'monospace',
                    color: context.colors.textPrimaryColor,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDetails(Map<String, dynamic> details) {
    final buffer = StringBuffer();
    details.forEach((key, value) {
      buffer.writeln('$key: $value');
    });
    return buffer.toString().trimRight();
  }
}
