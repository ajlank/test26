import 'dart:async';
import 'package:flutter/material.dart';

/// Custom horizontal scrollbar for PageView that provides visual feedback
/// during horizontal swiping/dragging.
///
/// This scrollbar extends [RawScrollbar] to provide:
/// - Custom styling with rounded corners
/// - Drag detection callbacks for showing/hiding overlay
/// - Auto-hide functionality after user stops interacting
/// - Smooth fade animations
class DuaHorizontalScrollbar extends StatefulWidget {
  /// The [PageController] that controls the PageView
  final PageController controller;

  /// Whether to show the track when hovering
  final bool showTrackOnHover;

  /// Predicate that determines if scroll notifications should be processed
  final ScrollNotificationPredicate notificationPredicate;

  /// The child widget (typically a PageView)
  final Widget child;

  /// Callback when drag starts
  final VoidCallback? onDragStart;

  /// Callback when drag ends
  final VoidCallback? onDragEnd;

  /// Bottom offset for scrollbar positioning (e.g., for audio player space)
  final double bottomOffset;

  /// Audio player height (0 when no player or player is hidden)
  final double audioPlayerHeight;

  const DuaHorizontalScrollbar({
    super.key,
    required this.controller,
    required this.child,
    this.showTrackOnHover = true,
    required this.notificationPredicate,
    this.onDragStart,
    this.onDragEnd,
    this.bottomOffset = 0,
    this.audioPlayerHeight = 0,
  });

  @override
  State<DuaHorizontalScrollbar> createState() => _DuaHorizontalScrollbarState();
}

class _DuaHorizontalScrollbarState extends State<DuaHorizontalScrollbar> {
  Timer? _hideTimer;
  bool _isVisible = false;
  bool _isControllerAttached = false;

  @override
  void initState() {
    super.initState();
    // Check if controller is already attached
    _checkControllerAttachment();
    // Listen for controller attachment
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  void _checkControllerAttachment() {
    final wasAttached = _isControllerAttached;
    _isControllerAttached = widget.controller.hasClients;
    if (_isControllerAttached && !wasAttached && mounted) {
      setState(() {});
    }
  }

  void _onControllerChanged() {
    _checkControllerAttachment();
  }

  void _showScrollbar() {
    _hideTimer?.cancel();
    if (!_isVisible) {
      setState(() {
        _isVisible = true;
      });
    }

    // Hide after 1.5 seconds of inactivity
    _hideTimer = Timer(const Duration(milliseconds: 1526), () {
      if (mounted) {
        setState(() {
          _isVisible = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _CustomRawScrollbar(
      controller: widget.controller,
      thumbVisibility: _isVisible,
      trackVisibility: false,
      interactive: true,
      notificationPredicate: widget.notificationPredicate,
      fadeDuration: const Duration(milliseconds: 526),
      timeToFade: const Duration(milliseconds: 100),
      thickness: 18,
      minThumbLength: 48, // Minimum thumb width to prevent tiny dot
      thumbColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6),
      radius: const Radius.circular(20),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        // 80px from bottom + audio player height (if visible)
        bottom: 80 + widget.audioPlayerHeight,
      ),
      // Callbacks triggered ONLY when user drags the scrollbar thumb
      onThumbDragStart: widget.onDragStart,
      onThumbDragEnd: widget.onDragEnd,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          // Show scrollbar on any scroll activity
          if (notification is ScrollStartNotification ||
              notification is ScrollUpdateNotification ||
              notification is UserScrollNotification) {
            _showScrollbar();
          }
          return false;
        },
        child: widget.child,
      ),
    );
  }
}

/// Custom RawScrollbar that ensures minimum thumb size and provides
/// callbacks for thumb drag events (not triggered by PageView swipes)
class _CustomRawScrollbar extends RawScrollbar {
  /// Callback when user starts dragging the scrollbar thumb
  final VoidCallback? onThumbDragStart;

  /// Callback when user stops dragging the scrollbar thumb
  final VoidCallback? onThumbDragEnd;

  const _CustomRawScrollbar({
    super.controller,
    super.thumbVisibility,
    super.trackVisibility,
    super.interactive,
    super.notificationPredicate,
    super.fadeDuration,
    super.timeToFade,
    super.thickness,
    super.thumbColor,
    super.radius,
    super.padding,
    super.minThumbLength,
    this.onThumbDragStart,
    this.onThumbDragEnd,
    required super.child,
  });

  @override
  RawScrollbarState<RawScrollbar> createState() => _CustomRawScrollbarState();
}

class _CustomRawScrollbarState extends RawScrollbarState<_CustomRawScrollbar> {
  @override
  void updateScrollbarPainter() {
    super.updateScrollbarPainter();
    // Ensure minimum thumb length is respected
    scrollbarPainter.minLength = widget.minThumbLength;
  }

  @override
  void handleThumbPress() {
    super.handleThumbPress();
    // Called ONLY when user touches the scrollbar thumb
    widget.onThumbDragStart?.call();
  }

  @override
  void handleThumbPressEnd(Offset localPosition, Velocity velocity) {
    super.handleThumbPressEnd(localPosition, velocity);
    // Called ONLY when user releases the scrollbar thumb
    widget.onThumbDragEnd?.call();
  }
}
