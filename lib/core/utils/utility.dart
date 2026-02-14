/// Helper utility functions for error handling and common operations
library;

import 'package:flutter/material.dart';

/// Executes a synchronous function and returns its result, or a default value on error
///
/// Example:
/// ```dart
/// final result = catchAndReturn<String>(
///   () => someRiskyOperation(),
///   defaultValue: 'fallback'
/// );
/// ```
T catchAndReturn<T>(T Function() function, {T? defaultValue}) {
  try {
    return function();
  } catch (e) {
    if (defaultValue != null) {
      return defaultValue;
    }
    rethrow;
  }
}

/// Executes an asynchronous function and returns its result, or a default value on error
///
/// Example:
/// ```dart
/// final result = await catchFutureAndReturn<String>(
///   () async => await someAsyncOperation(),
///   defaultValue: 'fallback'
/// );
/// ```
Future<T> catchFutureAndReturn<T>(
  Future<T> Function() function, {
  T? defaultValue,
}) async {
  try {
    return await function();
  } catch (e) {
    if (defaultValue != null) {
      return defaultValue;
    }
    rethrow;
  }
}

/// Executes an asynchronous void function with error handling
/// Matches dua-flutter-v4 catchFutureOrVoid pattern
Future<void> catchFutureOrVoid(
  Future<void> Function() function, {
  void Function(Object, StackTrace)? onError,
}) async {
  try {
    await function();
  } catch (error, stackTrace) {
    if (onError != null) {
      onError(error, stackTrace);
    }
  }
}

String getCurrentLanguage(BuildContext context) {
  return Localizations.localeOf(context).languageCode;
}
