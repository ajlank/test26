import 'dart:developer' as dev;
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Whether to show logs (only in debug mode)
const bool showLog = kDebugMode;

/// Log an error message
void logErrorStatic<T extends Object>(T? exception, String name) {
  if (!showLog) return;

  final String logName =
      "$name ERROR - ${DateTime.now().toIso8601String().substring(11, 23)}";
  final String message =
      "${Platform.isIOS ? "" : logName} ${exception is Error ? "$exception ${exception.stackTrace}" : exception}";

  if (Platform.isIOS) {
    dev.log(message, name: logName);
  } else {
    dev.log(message, name: logName);
  }
}

/// Log an info message
void logInfoStatic<T extends Object>(T? object, String name) {
  if (!showLog) return;

  final String logName =
      "$name INFO - ${DateTime.now().toIso8601String().substring(11, 23)}";
  final String message =
      "${Platform.isIOS ? "" : logName} ${object is Error ? "$object ${object.stackTrace}" : object}";

  if (Platform.isIOS) {
    dev.log(message, name: logName);
  } else {
    dev.log(message, name: logName);
  }
}

/// Log a warning message
void logWarningStatic<T extends Object>(T? object, String name) {
  if (!showLog) return;

  final String logName =
      "$name WARNING - ${DateTime.now().toIso8601String().substring(11, 23)}";
  final String message = "${Platform.isIOS ? "" : logName} $object";

  if (Platform.isIOS) {
    dev.log(message, name: logName);
  } else {
    dev.log(message, name: logName);
  }
}

/// Catch and execute a future, logging any errors
Future<T?> catchFutureOrVoid<T>(Future<T> Function() function) async {
  try {
    return await function();
  } catch (e, stackTrace) {
    logErrorStatic('$e\n$stackTrace', 'catchFutureOrVoid');
    return null;
  }
}

/// Catch and return value, logging any errors
T? catchAndReturn<T>(T Function() function) {
  try {
    return function();
  } catch (e, stackTrace) {
    logErrorStatic('$e\n$stackTrace', 'catchAndReturn');
    return null;
  }
}
