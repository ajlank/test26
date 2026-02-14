import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// Callback type for checking if bars should be forced visible.
typedef ShouldForceVisibleCallback = bool Function();

/// Mixin that provides scroll-based visibility animation for app bars and bottom bars.
///
/// This mixin encapsulates the logic for gradually hiding/showing UI bars
/// based on scroll direction, providing a smooth user experience when reading content.
///
/// Usage:
/// 1. Add `with ScrollBarVisibilityMixin` to your State class
/// 2. Call `initScrollBarVisibility(scrollController)` in initState
/// 3. Call `disposeScrollBarVisibility()` in dispose
/// 4. Use `barVisibilityNotifier` with ValueListenableBuilder for animations
/// 5. Optionally provide a `shouldForceVisible` callback for audio player handling
///
/// Example:
/// ```dart
/// class _MyPageState extends State<MyPage> with ScrollBarVisibilityMixin {
///   @override
///   void initState() {
///     super.initState();
///     initScrollBarVisibility(
///       myScrollController,
///       shouldForceVisible: () => audioPresenter.currentUiState.showPlayerControls,
///     );
///   }
///
///   @override
///   void dispose() {
///     disposeScrollBarVisibility();
///     super.dispose();
///   }
/// }
/// ```
mixin ScrollBarVisibilityMixin<T extends StatefulWidget> on State<T> {
  /// ValueNotifier for bar visibility factor.
  /// - 0.0 = fully hidden
  /// - 1.0 = fully visible
  /// - Values between represent partial visibility
  final ValueNotifier<double> barVisibilityNotifier = ValueNotifier<double>(
    1.0,
  );

  /// Last scroll position for calculating delta
  double _lastScrollPosition = 0.0;

  /// Reference to the scroll controller being monitored
  ScrollController? _scrollController;

  /// Optional callback to check if bars should be forced visible (e.g., audio playing)
  ShouldForceVisibleCallback? _shouldForceVisible;

  /// Maximum scroll distance (in pixels) required to fully hide/show bars.
  /// A smaller threshold = more responsive, larger = slower animation.
  static const double scrollThreshold = 80.0;

  /// AppBar height used for calculating animation offset.
  /// Override this getter if your app bar has a different height.
  double get appBarHeight => kToolbarHeight + fivePx;

  /// Initializes the scroll bar visibility system.
  ///
  /// Must be called in initState after the scroll controller is available.
  /// [scrollController] - The ScrollController to monitor for scroll events.
  /// [shouldForceVisible] - Optional callback that returns true when bars should
  /// stay visible (e.g., when audio player controls are showing).
  void initScrollBarVisibility(
    ScrollController scrollController, {
    ShouldForceVisibleCallback? shouldForceVisible,
  }) {
    _scrollController = scrollController;
    _shouldForceVisible = shouldForceVisible;
    scrollController.addListener(_onScroll);
  }

  /// Switches to a new scroll controller.
  ///
  /// Removes listener from the old controller and adds it to the new one.
  /// Useful when switching between different scrollable views (e.g., PageView pages).
  void switchScrollController(ScrollController newController) {
    if (_scrollController == newController) return;

    // Remove listener from old controller
    _scrollController?.removeListener(_onScroll);

    // Update reference and add listener to new controller
    _scrollController = newController;
    _scrollController?.addListener(_onScroll);

    // Reset scroll position tracking
    _lastScrollPosition = _scrollController?.offset ?? 0.0;
  }

  /// Cleans up resources used by the mixin.
  ///
  /// Must be called in dispose before super.dispose().
  void disposeScrollBarVisibility() {
    _scrollController?.removeListener(_onScroll);
    barVisibilityNotifier.dispose();
  }

  /// Handles scroll position changes for gradual hide/show animation.
  ///
  /// This is the core logic that:
  /// - Shows bars when shouldForceVisible callback returns true
  /// - Shows bars when at top of list
  /// - Gradually hides bars when scrolling down
  /// - Gradually shows bars when scrolling up
  void _onScroll() {
    if (!mounted) return;

    // Check if bars should be forced visible (e.g., audio player controls showing)
    final bool forceVisible = _shouldForceVisible?.call() ?? false;
    if (forceVisible) {
      if (barVisibilityNotifier.value != 1.0) {
        barVisibilityNotifier.value = 1.0;
      }
      _lastScrollPosition = _scrollController!.offset;
      return;
    }

    final double currentPosition = _scrollController!.offset;
    final double delta = currentPosition - _lastScrollPosition;

    // At top of list, always show bars
    if (currentPosition <= zeroPx) {
      if (barVisibilityNotifier.value != 1.0) {
        barVisibilityNotifier.value = 1.0;
      }
      _lastScrollPosition = currentPosition;
      return;
    }

    // Calculate new visibility based on scroll delta
    double newVisibility = barVisibilityNotifier.value;

    if (delta > zeroPx) {
      // Scrolling down - hide bars gradually
      newVisibility -= delta / scrollThreshold;
    } else if (delta < zeroPx) {
      // Scrolling up - show bars gradually
      // delta is negative, so subtracting adds to visibility
      newVisibility -= delta / scrollThreshold;
    }

    // Clamp visibility between 0 and 1
    newVisibility = newVisibility.clamp(0.0, 1.0);

    // Only update if value changed to avoid unnecessary rebuilds
    if (barVisibilityNotifier.value != newVisibility) {
      barVisibilityNotifier.value = newVisibility;
    }

    _lastScrollPosition = currentPosition;
  }
}
