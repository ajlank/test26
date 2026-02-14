import 'package:flutter/material.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import '../constants/hadith_constants.dart';

/// Mixin that provides scroll-to-index retry logic for hadith presenters.
///
/// This mixin handles the common pattern of attempting to scroll to a specific
/// index in either a ScrollablePositionedList (vertical mode) or PageView
/// (slide mode), with automatic retry when controllers are not yet attached.
///
/// Usage:
/// ```dart
/// class MyPresenter extends BasePresenter<MyState> with HadithScrollMixin {
///   @override
///   ItemScrollController get itemScrollController => myItemScrollController;
///
///   @override
///   PageController get pageController => myPageController;
///
///   @override
///   bool get isVerticalViewMode => true;
///
///   void scrollToItem(int index) {
///     scrollToIndex(index, alignment: 0.1);
///   }
/// }
/// ```
mixin HadithScrollMixin {
  /// The ItemScrollController for vertical scroll mode (ScrollablePositionedList).
  /// Must be provided by the implementing class.
  ItemScrollController get itemScrollController;

  /// The PageController for slide/swipe mode (PageView).
  /// Must be provided by the implementing class.
  PageController get pageController;

  /// Whether the current view mode is vertical (true) or slide/page (false).
  /// Must be provided by the implementing class.
  bool get isVerticalViewMode;

  /// Tracks the pending scroll index during retry attempts.
  int? _pendingScrollIndex;

  /// Returns true if a scroll operation is pending.
  bool get hasScrollPending => _pendingScrollIndex != null;

  /// Gets the pending scroll index, if any.
  int? get pendingScrollIndex => _pendingScrollIndex;

  /// Clears the pending scroll index.
  void clearPendingScroll() {
    _pendingScrollIndex = null;
  }

  /// Scrolls to the specified index with automatic retry mechanism.
  ///
  /// [index] - The target index to scroll to.
  /// [alignment] - The alignment offset from the top of the viewport.
  ///   Defaults to [HadithScrollConstants.detailsScrollAlignment].
  /// [duration] - The duration of the scroll animation.
  ///   Defaults to [HadithScrollConstants.scrollAnimationDuration].
  /// [curve] - The animation curve. Defaults to [Curves.easeOut].
  /// [useJumpForPageView] - If true, uses jumpToPage instead of animateToPage
  ///   for PageController. Defaults to true.
  void scrollToIndex(
    int index, {
    double alignment = HadithScrollConstants.detailsScrollAlignment,
    Duration duration = HadithScrollConstants.scrollAnimationDuration,
    Curve curve = Curves.easeOut,
    bool useJumpForPageView = true,
  }) {
    _pendingScrollIndex = index;
    _tryScrollToIndex(
      index,
      alignment: alignment,
      duration: duration,
      curve: curve,
      useJumpForPageView: useJumpForPageView,
    );
  }

  /// Internal method that attempts to scroll with retry mechanism.
  void _tryScrollToIndex(
    int index, {
    required double alignment,
    required Duration duration,
    required Curve curve,
    required bool useJumpForPageView,
    int attempt = 0,
  }) {
    if (attempt >= HadithScrollConstants.maxRetries) {
      _pendingScrollIndex = null;
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_pendingScrollIndex == null) return;

      if (isVerticalViewMode) {
        _tryScrollItemController(
          index,
          alignment: alignment,
          duration: duration,
          curve: curve,
          useJumpForPageView: useJumpForPageView,
          attempt: attempt,
        );
      } else {
        _tryScrollPageController(
          index,
          duration: duration,
          curve: curve,
          useJumpForPageView: useJumpForPageView,
          alignment: alignment,
          attempt: attempt,
        );
      }
    });
  }

  /// Attempts to scroll using ItemScrollController (vertical mode).
  void _tryScrollItemController(
    int index, {
    required double alignment,
    required Duration duration,
    required Curve curve,
    required bool useJumpForPageView,
    required int attempt,
  }) {
    if (itemScrollController.isAttached) {
      itemScrollController.scrollTo(
        index: index,
        duration: duration,
        curve: curve,
        alignment: alignment,
      );
      _pendingScrollIndex = null;
    } else {
      // Retry after a short delay
      Future.delayed(HadithScrollConstants.scrollRetryDelay, () {
        _tryScrollToIndex(
          index,
          alignment: alignment,
          duration: duration,
          curve: curve,
          useJumpForPageView: useJumpForPageView,
          attempt: attempt + 1,
        );
      });
    }
  }

  /// Attempts to scroll using PageController (slide mode).
  void _tryScrollPageController(
    int index, {
    required Duration duration,
    required Curve curve,
    required bool useJumpForPageView,
    required double alignment,
    required int attempt,
  }) {
    if (pageController.hasClients) {
      if (useJumpForPageView) {
        pageController.jumpToPage(_pendingScrollIndex!);
      } else {
        pageController.animateToPage(
          _pendingScrollIndex!,
          duration: duration,
          curve: curve,
        );
      }
      _pendingScrollIndex = null;
    } else {
      // Retry after a short delay
      Future.delayed(HadithScrollConstants.scrollRetryDelay, () {
        _tryScrollToIndex(
          index,
          alignment: alignment,
          duration: duration,
          curve: curve,
          useJumpForPageView: useJumpForPageView,
          attempt: attempt + 1,
        );
      });
    }
  }
}
