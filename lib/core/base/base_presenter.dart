import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'base_ui_state.dart';

/// Helper function to load and register a presenter with GetX
T loadPresenter<T extends BasePresenter>(T presenter) => Get.put(presenter);

/// Helper function to manually unload a presenter from GetX
void unloadPresenterManually<T extends BasePresenter>() => Get.delete<T>();

/// Interface for classes that have a UI state
abstract class HasUiState<S extends BaseUiState> {
  Obs<S> get uiState;
}

/// Mixin that provides common presenter functionality
mixin CommonPresenterMixin<U extends BaseUiState> on BasePresenter<U>
    implements HasUiState<U> {
  @override
  Obs<U> get uiState;

  U get currentUiState;

  @override
  Future<void> addUserMessage(String message) async {
    if (isClosed) return;

    // Defer state update to next microtask to avoid setState during build
    await Future.microtask(() {
      if (isClosed) return;
      final dynamic currentState = currentUiState;
      uiState.value = currentState.copyWith(userMessage: message) as U;
      showMessage(message: message);
    });
  }

  @override
  Future<void> toggleLoading({required bool loading}) async {
    if (isClosed) return;

    // Defer state update to next microtask to avoid setState during build
    await Future.microtask(() {
      if (isClosed) return;
      final dynamic currentState = currentUiState;
      uiState.value = currentState.copyWith(isLoading: loading) as U;
    });
  }

  /// Override this to show messages to the user (e.g., SnackBar, Toast)
  void showMessage({required String message}) {
    // Default implementation - can be overridden
  }
}

/// Base presenter class that extends GetxController
/// Provides common functionality for all presenters in the application
abstract class BasePresenter<U extends BaseUiState> extends GetxController {
  final List<StreamSubscription> _subscriptions = [];
  final List<Timer> _timers = [];

  /// Toggle loading state
  Future<void> toggleLoading({required bool loading});

  /// Add a user message to the state
  Future<void> addUserMessage(String message);

  @protected
  void addTimer(Timer timer) {
    _timers.add(timer);
  }

  @protected
  void addSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  @protected
  Future<void> executeTaskWithLoading(FutureOr<void> Function() task) async {
    await toggleLoading(loading: true);
    try {
      await task();
    } finally {
      await toggleLoading(loading: false);
    }
  }

  @override
  void onClose() {
    // Cancel all subscriptions
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();

    // Cancel all timers
    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();

    super.onClose();
  }
}

/// Custom Obs wrapper for reactive state management
class Obs<T> extends Rx<T> {
  Obs(super.initial);
}
