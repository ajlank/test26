import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_positioned_list/slide_fade_transition.dart';

typedef CustomScrollThumbBuilder =
    Widget Function(
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double height,
    );

/// A draggable scrollbar widget designed to work with CustomScrollView and regular ScrollController
/// Provides a floating, draggable scroll thumb for quick navigation through long lists
class DraggableScrollbarCustomScrollView extends StatefulWidget {
  const DraggableScrollbarCustomScrollView({
    super.key,
    this.alwaysVisibleScrollThumb = false,
    required this.heightScrollThumb,
    required this.backgroundColor,
    required this.scrollThumbBuilder,
    required this.child,
    required this.controller,
    this.padding,
    this.scrollbarAnimationDuration = const Duration(milliseconds: 300),
    this.scrollbarTimeToFade = const Duration(milliseconds: 600),
    this.onDragging,
    this.topOffset = 0.0,
    this.bottomOffset = 0.0,
  });

  /// Named constructor with arrow icon thumb
  DraggableScrollbarCustomScrollView.arrows({
    super.key,
    Key? scrollThumbKey,
    this.alwaysVisibleScrollThumb = false,
    required this.child,
    required this.controller,
    this.heightScrollThumb = 60.0,
    this.backgroundColor = Colors.white,
    this.padding,
    this.scrollbarAnimationDuration = const Duration(milliseconds: 300),
    this.scrollbarTimeToFade = const Duration(milliseconds: 600),
    this.onDragging,
    this.topOffset = 0.0,
    this.bottomOffset = 0.0,
  }) : scrollThumbBuilder = _thumbArrowBuilder(
         scrollThumbKey,
         alwaysVisibleScrollThumb,
       );

  final Widget child;
  final CustomScrollThumbBuilder scrollThumbBuilder;
  final double heightScrollThumb;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final Duration scrollbarAnimationDuration;
  final Duration scrollbarTimeToFade;
  final ScrollController controller;
  final bool alwaysVisibleScrollThumb;
  final void Function({required bool dragging})? onDragging;
  final double topOffset;
  final double bottomOffset;

  @override
  DraggableScrollbarCustomScrollViewState createState() =>
      DraggableScrollbarCustomScrollViewState();

  static Widget buildScrollThumb({
    required Widget scrollThumb,
    required Color backgroundColor,
    required Animation<double> thumbAnimation,
    required bool alwaysVisibleScrollThumb,
  }) {
    if (alwaysVisibleScrollThumb) return scrollThumb;

    return SlideFadeTransition(
      key: const ValueKey('SlideFadeTransition2938492'),
      animation: thumbAnimation,
      child: scrollThumb,
    );
  }

  static CustomScrollThumbBuilder _thumbArrowBuilder(
    Key? scrollThumbKey,
    bool alwaysVisibleScrollThumb,
  ) {
    return (
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double height,
    ) {
      final ClipPath scrollThumb = ClipPath(
        key: const Key('ScrollThumbBuilderClipPath'),
        child: Container(
          key: scrollThumbKey,
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(50),
              bottomLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
          ),
          child: Icon(Icons.unfold_more, color: Colors.grey.shade100),
        ),
      );

      return buildScrollThumb(
        scrollThumb: scrollThumb,
        backgroundColor: backgroundColor,
        thumbAnimation: thumbAnimation,
        alwaysVisibleScrollThumb: alwaysVisibleScrollThumb,
      );
    };
  }
}

class DraggableScrollbarCustomScrollViewState
    extends State<DraggableScrollbarCustomScrollView>
    with TickerProviderStateMixin {
  // Use ValueNotifiers for reactive state management
  final ValueNotifier<double> _barOffsetNotifier = ValueNotifier<double>(0.0);
  final ValueNotifier<double> _viewOffsetNotifier = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> _isDragInProcessNotifier = ValueNotifier<bool>(
    false,
  );

  late AnimationController _thumbAnimationController;
  late Animation<double> _thumbAnimation;
  Timer? _fadeoutTimer;
  Timer? _updateTimer;

  double? _pendingBarOffset;
  double? _pendingViewOffset;
  double? _cachedBarMaxExtent;
  BoxConstraints? _constraints;

  @override
  void initState() {
    super.initState();

    // Initialize ValueNotifiers
    _barOffsetNotifier.value = 0.0;
    _viewOffsetNotifier.value = 0.0;
    _isDragInProcessNotifier.value = false;

    _thumbAnimationController = AnimationController(
      vsync: this,
      duration: widget.scrollbarAnimationDuration,
    );

    _thumbAnimation = CurvedAnimation(
      parent: _thumbAnimationController,
      curve: Curves.fastOutSlowIn,
    );

    if (widget.alwaysVisibleScrollThumb) {
      _thumbAnimationController.value = 1.0;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _showScrollbar();
        }
      });
    }

    // Attach scroll listener
    widget.controller.addListener(_onScrollControllerChanged);
  }

  void _onScrollControllerChanged() {
    if (mounted) {
      _showScrollbar();
    }
  }

  @override
  void didUpdateWidget(DraggableScrollbarCustomScrollView oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If controller changed, re-attach listener
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onScrollControllerChanged);
      widget.controller.addListener(_onScrollControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onScrollControllerChanged);
    _thumbAnimationController.dispose();
    _fadeoutTimer?.cancel();
    _updateTimer?.cancel();
    _barOffsetNotifier.dispose();
    _viewOffsetNotifier.dispose();
    _isDragInProcessNotifier.dispose();
    super.dispose();
  }

  double get barMaxScrollExtent {
    if (_cachedBarMaxExtent != null) return _cachedBarMaxExtent!;
    if (_constraints == null) return 0;
    _cachedBarMaxExtent =
        (_constraints!.maxHeight -
                widget.heightScrollThumb -
                widget.topOffset -
                widget.bottomOffset)
            .clamp(0, double.infinity);
    return _cachedBarMaxExtent!;
  }

  double get barMinScrollExtent => 0;

  double get viewMaxScrollExtent {
    if (!widget.controller.hasClients) return 0;
    if (!widget.controller.position.hasViewportDimension) return 0;

    final double extent =
        widget.controller.position.maxScrollExtent -
        widget.controller.position.minScrollExtent;
    if (!extent.isFinite || extent <= 0) return 0;
    return extent;
  }

  double get viewMinScrollExtent {
    if (!widget.controller.hasClients) return 0;
    if (!widget.controller.position.hasViewportDimension) return 0;
    return widget.controller.position.minScrollExtent;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (_constraints != constraints) {
          _constraints = constraints;
          _cachedBarMaxExtent = null;
        }

        return NotificationListener<ScrollNotification>(
          key: const Key('DraggableCustomScrollViewNotificationListener'),
          onNotification: (ScrollNotification notification) {
            changePosition(notification);
            return false;
          },
          child: Stack(
            key: const Key('DraggableCustomScrollViewWholeView'),
            children: <Widget>[
              RepaintBoundary(child: widget.child),
              if (barMaxScrollExtent > 0)
                ValueListenableBuilder<double>(
                  valueListenable: _barOffsetNotifier,
                  builder: (context, barOffset, child) {
                    return Positioned(
                      right: 0,
                      top: max(widget.topOffset, barOffset + widget.topOffset),
                      child: RepaintBoundary(
                        key: const Key(
                          'RepaintBoundaryScrollbarDraggableCustomScrollView',
                        ),
                        child: Padding(
                          padding: widget.padding ?? EdgeInsets.zero,
                          child: Container(
                            // Add extra touch area
                            padding: const EdgeInsets.only(
                              left: 8,
                              top: 12,
                              bottom: 12,
                            ),
                            child: GestureDetector(
                              key: const Key(
                                'RepaintBoundaryScrollbarDraggableCustomScrollViewGD',
                              ),
                              behavior: HitTestBehavior.opaque,
                              onVerticalDragStart: _onVerticalDragStart,
                              onVerticalDragUpdate: _onVerticalDragUpdate,
                              onVerticalDragEnd: _onVerticalDragEnd,
                              onTap: () {
                                if (mounted) {
                                  _showScrollbar();
                                }
                              },
                              child: widget.scrollThumbBuilder(
                                widget.backgroundColor,
                                _thumbAnimation,
                                widget.heightScrollThumb,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void _scheduleUpdate() {
    if (_updateTimer?.isActive == true) return;

    _updateTimer = Timer(const Duration(milliseconds: 8), () {
      if (mounted && _pendingBarOffset != null && _pendingViewOffset != null) {
        _barOffsetNotifier.value = _pendingBarOffset!;
        _viewOffsetNotifier.value = _pendingViewOffset!;
        _pendingBarOffset = null;
        _pendingViewOffset = null;
      }
    });
  }

  void changePosition(ScrollNotification notification) {
    // Show scrollbar on scroll notifications
    if (notification is ScrollStartNotification ||
        notification is ScrollUpdateNotification ||
        notification is OverscrollNotification ||
        notification is UserScrollNotification) {
      if (mounted && !_isDragInProcessNotifier.value) {
        _showScrollbar();
      }
    }

    if (!widget.controller.hasClients) return;
    if (_isDragInProcessNotifier.value) return;

    if (notification is ScrollUpdateNotification) {
      final double minExtent = widget.controller.position.minScrollExtent;
      final double maxExtent = widget.controller.position.maxScrollExtent;
      final double extent = maxExtent - minExtent;
      final double controllerPixels = widget.controller.position.pixels;
      final double clampedPixels = controllerPixels.clamp(minExtent, maxExtent);

      double newBarOffset = _barOffsetNotifier.value;

      if (extent > 0 && extent.isFinite && barMaxScrollExtent > 0) {
        final double normalized = (clampedPixels - minExtent) / extent;
        newBarOffset = (normalized * barMaxScrollExtent).clamp(
          barMinScrollExtent,
          barMaxScrollExtent,
        );
      }

      const double threshold = 0.5;
      if ((newBarOffset - _barOffsetNotifier.value).abs() > threshold ||
          (clampedPixels - _viewOffsetNotifier.value).abs() > threshold) {
        _pendingBarOffset = newBarOffset;
        _pendingViewOffset = clampedPixels;
        _scheduleUpdate();
      }
    }
  }

  void _showScrollbar() {
    _fadeoutTimer?.cancel();

    if (_thumbAnimationController.status != AnimationStatus.forward &&
        _thumbAnimationController.status != AnimationStatus.completed) {
      if (mounted) {
        _thumbAnimationController.forward();
      }
    }

    _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
      if (mounted && !_isDragInProcessNotifier.value) {
        _thumbAnimationController.reverse();
        _fadeoutTimer = null;
      }
    });
  }

  void _onVerticalDragStart(DragStartDetails details) {
    widget.onDragging?.call(dragging: true);
    _fadeoutTimer?.cancel();
    _isDragInProcessNotifier.value = true;

    if (_thumbAnimationController.status != AnimationStatus.forward &&
        _thumbAnimationController.status != AnimationStatus.completed) {
      _thumbAnimationController.forward();
    }
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    widget.onDragging?.call(dragging: true);

    if (!_isDragInProcessNotifier.value) return;

    _barOffsetNotifier.value = (_barOffsetNotifier.value + details.delta.dy)
        .clamp(barMinScrollExtent, barMaxScrollExtent);

    final double indexRatio = barMaxScrollExtent > 0
        ? _barOffsetNotifier.value / barMaxScrollExtent
        : 0;

    if (widget.controller.hasClients) {
      final ScrollPosition position = widget.controller.position;
      final double minExtent = position.minScrollExtent;
      final double maxExtent = position.maxScrollExtent;
      final double span = maxExtent - minExtent;
      final double unclampedOffset = span <= 0
          ? minExtent
          : (minExtent + indexRatio * span);
      final double targetOffset = unclampedOffset.clamp(minExtent, maxExtent);

      widget.controller.jumpTo(targetOffset);
      _viewOffsetNotifier.value = targetOffset;
    }

    if (_thumbAnimationController.status != AnimationStatus.forward &&
        _thumbAnimationController.status != AnimationStatus.completed) {
      _thumbAnimationController.forward();
    }
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    widget.onDragging?.call(dragging: false);
    _isDragInProcessNotifier.value = false;

    _fadeoutTimer?.cancel();
    _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
      if (mounted && !_isDragInProcessNotifier.value) {
        _thumbAnimationController.reverse();
        _fadeoutTimer = null;
      }
    });
  }
}
