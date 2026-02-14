import 'dart:async';

/// Log levels for notification debugging
enum NotificationLogLevel { info, debug, warning, error }

/// A single log entry for notification debugging
class NotificationLogEntry {
  final DateTime timestamp;
  final NotificationLogLevel level;
  final String source;
  final String message;
  final Map<String, dynamic>? details;

  NotificationLogEntry({
    required this.timestamp,
    required this.level,
    required this.source,
    required this.message,
    this.details,
  });

  String get levelString {
    switch (level) {
      case NotificationLogLevel.info:
        return 'INFO';
      case NotificationLogLevel.debug:
        return 'DEBUG';
      case NotificationLogLevel.warning:
        return 'WARN';
      case NotificationLogLevel.error:
        return 'ERROR';
    }
  }

  String get formattedTimestamp {
    final h = timestamp.hour.toString().padLeft(2, '0');
    final m = timestamp.minute.toString().padLeft(2, '0');
    final s = timestamp.second.toString().padLeft(2, '0');
    final ms = timestamp.millisecond.toString().padLeft(3, '0');
    return '$h:$m:$s.$ms';
  }

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('[$formattedTimestamp] [$levelString] [$source]');
    buffer.writeln(message);
    if (details != null && details!.isNotEmpty) {
      buffer.writeln('Details: $details');
    }
    return buffer.toString();
  }
}

/// Singleton service that stores notification logs in memory
/// for debugging on real devices without IDE connection
class NotificationDebugLogger {
  // Singleton pattern
  static final NotificationDebugLogger _instance =
      NotificationDebugLogger._internal();
  factory NotificationDebugLogger() => _instance;
  NotificationDebugLogger._internal();

  /// Maximum number of log entries to keep in memory
  static const int _maxLogEntries = 500;

  /// In-memory log storage
  final List<NotificationLogEntry> _logs = [];

  /// Stream controller for real-time updates
  final StreamController<List<NotificationLogEntry>> _logStreamController =
      StreamController<List<NotificationLogEntry>>.broadcast();

  /// Get all logs (read-only)
  List<NotificationLogEntry> get logs => List.unmodifiable(_logs);

  /// Stream of logs for real-time UI updates
  Stream<List<NotificationLogEntry>> get logStream =>
      _logStreamController.stream;

  /// Log a message with specified level
  void log(
    NotificationLogLevel level,
    String source,
    String message, {
    Map<String, dynamic>? details,
  }) {
    final entry = NotificationLogEntry(
      timestamp: DateTime.now(),
      level: level,
      source: source,
      message: message,
      details: details,
    );

    _logs.add(entry);

    // Trim old entries if exceeding max
    while (_logs.length > _maxLogEntries) {
      _logs.removeAt(0);
    }

    // Notify listeners
    _logStreamController.add(List.unmodifiable(_logs));
  }

  /// Log an info message
  void logInfo(String source, String message, {Map<String, dynamic>? details}) {
    log(NotificationLogLevel.info, source, message, details: details);
  }

  /// Log a debug message
  void logDebug(
    String source,
    String message, {
    Map<String, dynamic>? details,
  }) {
    log(NotificationLogLevel.debug, source, message, details: details);
  }

  /// Log a warning message
  void logWarning(
    String source,
    String message, {
    Map<String, dynamic>? details,
  }) {
    log(NotificationLogLevel.warning, source, message, details: details);
  }

  /// Log an error message
  void logError(
    String source,
    String message, {
    Map<String, dynamic>? details,
  }) {
    log(NotificationLogLevel.error, source, message, details: details);
  }

  /// Clear all logs
  void clearLogs() {
    _logs.clear();
    _logStreamController.add(List.unmodifiable(_logs));
  }

  /// Export all logs as a single text string for clipboard
  String exportLogsAsText() {
    if (_logs.isEmpty) {
      return 'No logs available.';
    }

    final buffer = StringBuffer();
    buffer.writeln('=== Notification Debug Logs ===');
    buffer.writeln('Exported at: ${DateTime.now().toIso8601String()}');
    buffer.writeln('Total entries: ${_logs.length}');
    buffer.writeln('================================\n');

    for (final entry in _logs) {
      buffer.writeln(entry.toString());
    }

    return buffer.toString();
  }

  /// Dispose the stream controller
  void dispose() {
    _logStreamController.close();
  }
}
