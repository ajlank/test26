import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/shared/external_libs/draggable_scrollbar_positioned_list/slide_fade_transition.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

typedef ScrollThumbBuilder =
    Widget Function(
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double height,
    );

class DraggableScrollbarPositionedList extends StatefulWidget {
  DraggableScrollbarPositionedList({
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
    required this.onDragging,
    this.useSmoothScrolling = false,
    this.scrollAlignment = 0.0,
  }) : assert(child.scrollDirection == Axis.vertical);

  DraggableScrollbarPositionedList.arrows({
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
    this.useSmoothScrolling = false,
    this.scrollAlignment = 0.0,
  }) : scrollThumbBuilder = _thumbArrowBuilder(
         scrollThumbKey,
         alwaysVisibleScrollThumb,
       );

  DraggableScrollbarPositionedList.chevrons({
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
    this.useSmoothScrolling = false,
    this.scrollAlignment = 0.0,
  }) : scrollThumbBuilder = _thumbChevronsBuilder(
         scrollThumbKey,
         alwaysVisibleScrollThumb,
       );

  final ScrollablePositionedList child;

  final ScrollThumbBuilder scrollThumbBuilder;

  final double heightScrollThumb;

  final Color backgroundColor;

  final EdgeInsetsGeometry? padding;

  final Duration scrollbarAnimationDuration;

  final Duration scrollbarTimeToFade;

  final ItemScrollController controller;

  final bool alwaysVisibleScrollThumb;

  final void Function({required bool dragging})? onDragging;

  /// When true, dragging the scrollbar uses smooth pixel-based scrolling.
  /// When false (default), dragging jumps by item index.
  final bool useSmoothScrolling;

  /// Alignment offset from top of viewport when jumping by index.
  /// 0.0 = top of viewport, 0.12 = 12% from top, etc.
  final double scrollAlignment;

  @override
  DraggableScrollbarPositionedListState createState() =>
      DraggableScrollbarPositionedListState();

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

  static ScrollThumbBuilder _thumbArrowBuilder(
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

  static ScrollThumbBuilder _thumbChevronsBuilder(
    Key? scrollThumbKey,
    bool alwaysVisibleScrollThumb,
  ) {
    return (
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double height,
    ) {
      final scrollThumb = Container(
        key: scrollThumbKey,
        alignment: Alignment.center,
        height: 40,
        width: 16,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svg/chevrons_left.svg'),
            SvgPicture.asset('assets/svg/chevrons_right.svg'),
          ],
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

class DraggableScrollbarPositionedListState
    extends State<DraggableScrollbarPositionedList>
    with TickerProviderStateMixin {
  late double _barOffset;
  late double _viewOffset;
  late bool _isDragInProcess;

  late AnimationController _thumbAnimationController;
  late Animation<double> _thumbAnimation;
  Timer? _fadeoutTimer;

  @override
  void initState() {
    super.initState();

    _barOffset = 0.0;
    _viewOffset = 0.0;

    _isDragInProcess = false;

    _thumbAnimationController = AnimationController(
      vsync: this,
      duration: widget.scrollbarAnimationDuration,
    );

    _thumbAnimation = CurvedAnimation(
      parent: _thumbAnimationController,
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  void dispose() {
    _thumbAnimationController.dispose();
    _fadeoutTimer?.cancel();
    super.dispose();
  }

  double get barMaxScrollExtent {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox?.hasSize == true) {
      return renderBox!.size.height - widget.heightScrollThumb - 100;
    }
    return 0.0;
  }

  double get barMinScrollExtent => 0;

  double get viewMaxScrollExtent {
    final scrollController = widget.controller.scrollController;
    if (scrollController == null || !scrollController.hasClients) return 0;
    if (scrollController.positions.length != 1) return 0;
    return scrollController.position.maxScrollExtent -
        scrollController.position.minScrollExtent;
  }

  double get viewMinScrollExtent {
    final scrollController = widget.controller.scrollController;
    if (scrollController == null || !scrollController.hasClients) return 0;
    if (scrollController.positions.length != 1) return 0;
    return scrollController.position.minScrollExtent;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return NotificationListener<ScrollNotification>(
          key: const Key('DraggableListViewNotificationListener'),
          onNotification: (ScrollNotification notification) {
            changePosition(notification);
            return false;
          },
          child: Stack(
            key: const Key('DraggableListViewWholeView'),
            children: <Widget>[
              RepaintBoundary(child: widget.child),
              Positioned(
                key: const Key('RepaintBoundaryScrollbarDraggableListView'),
                top: _barOffset + 100,
                right: 0,
                child: Padding(
                  padding: widget.padding ?? EdgeInsets.zero,
                  child: GestureDetector(
                    key: const Key(
                      'RepaintBoundaryScrollbarDraggableListViewGD',
                    ),
                    onVerticalDragStart: _onVerticalDragStart,
                    onVerticalDragUpdate: _onVerticalDragUpdate,
                    onVerticalDragEnd: _onVerticalDragEnd,
                    child: widget.scrollThumbBuilder(
                      widget.backgroundColor,
                      _thumbAnimation,
                      widget.heightScrollThumb,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void changePosition(ScrollNotification notification) {
    // Only process notifications that actually update state
    if (notification is! ScrollUpdateNotification &&
        notification is! OverscrollNotification) {
      return;
    }

    if (_isDragInProcess) {
      return;
    }
    if (!mounted) {
      return;
    }

    // Show thumb animation immediately (doesn't need scroll controller)
    // This ensures the thumb shows even during widget rebuilds
    _showThumbAndResetTimer();

    // Capture scroll delta now since notification might not be available in callback
    final double? scrollDelta = notification is ScrollUpdateNotification
        ? notification.scrollDelta
        : null;

    // Defer position calculation to after the frame to avoid "Build scheduled during frame" errors
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _updateBarPosition(scrollDelta);
    });
  }

  /// Shows the thumb animation and resets the fadeout timer
  void _showThumbAndResetTimer() {
    if (!mounted) return;

    // Show thumb if not already showing
    if (_thumbAnimationController.status != AnimationStatus.forward &&
        _thumbAnimationController.status != AnimationStatus.completed) {
      _thumbAnimationController.forward();
    }

    // Reset fadeout timer
    _fadeoutTimer?.cancel();
    _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
      if (mounted) {
        _thumbAnimationController.reverse();
      }
      _fadeoutTimer = null;
    });
  }

  /// Updates the bar position based on scroll delta
  void _updateBarPosition(double? scrollDelta) {
    if (!mounted) return;
    if (_isDragInProcess) return;

    final scrollController = widget.controller.scrollController;
    if (scrollController == null || !scrollController.hasClients) {
      // Controller not ready yet - the thumb is still visible
      // Position will be updated on next scroll event
      return;
    }
    if (scrollController.positions.length != 1) {
      return;
    }

    final maxScrollExtent = barMaxScrollExtent;
    if (maxScrollExtent <= 0) {
      return;
    }

    if (_barOffset == 0.0) {
      _barOffset =
          maxScrollExtent * viewMinScrollExtent.abs() / viewMaxScrollExtent;
    }

    if (scrollDelta != null) {
      setState(() {
        _barOffset += getBarDelta(
          scrollDelta,
          maxScrollExtent,
          viewMaxScrollExtent,
        );

        if (_barOffset < barMinScrollExtent) {
          _barOffset = barMinScrollExtent;
        }
        if (_barOffset > maxScrollExtent) {
          _barOffset = maxScrollExtent;
        }

        _viewOffset += scrollDelta;

        if (_viewOffset < scrollController.position.minScrollExtent) {
          _viewOffset = scrollController.position.minScrollExtent;
        }
        if (_viewOffset > viewMaxScrollExtent) {
          _viewOffset = viewMaxScrollExtent;
        }
      });
    }
  }

  double getBarDelta(
    double scrollViewDelta,
    double barMaxScrollExtent,
    double viewMaxScrollExtent,
  ) => scrollViewDelta * barMaxScrollExtent / viewMaxScrollExtent;

  double getScrollViewDelta(
    double barDelta,
    double barMaxScrollExtent,
    double viewMaxScrollExtent,
  ) => barDelta * viewMaxScrollExtent / barMaxScrollExtent;

  void _onVerticalDragStart(DragStartDetails details) {
    widget.onDragging?.call(dragging: true);
    setState(() {
      _isDragInProcess = true;
      _fadeoutTimer?.cancel();
    });
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    widget.onDragging?.call(dragging: true);
    setState(() {
      if (_thumbAnimationController.status != AnimationStatus.forward) {
        _thumbAnimationController.forward();
      }

      if (_isDragInProcess) {
        final scrollController = widget.controller.scrollController;
        if (scrollController == null || !scrollController.hasClients) return;
        if (scrollController.positions.length != 1) return;

        final maxScrollExtent = barMaxScrollExtent;
        if (maxScrollExtent <= 0) return;

        _barOffset += details.delta.dy;

        if (_barOffset < barMinScrollExtent) _barOffset = barMinScrollExtent;
        if (_barOffset > maxScrollExtent) _barOffset = maxScrollExtent;

        final double viewDelta = getScrollViewDelta(
          details.delta.dy,
          maxScrollExtent,
          viewMaxScrollExtent,
        );

        _viewOffset = scrollController.position.pixels + viewDelta;

        if (_viewOffset < scrollController.position.minScrollExtent) {
          _viewOffset = scrollController.position.minScrollExtent;
        }
        if (_viewOffset > viewMaxScrollExtent) {
          _viewOffset = viewMaxScrollExtent;
        }

        // Use smooth scrolling or jump by index based on setting
        if (widget.useSmoothScrolling) {
          scrollController.jumpTo(_viewOffset);
        } else {
          final index = _barOffset / maxScrollExtent * widget.child.itemCount;
          widget.controller.jumpTo(
            index: index.toInt(),
            alignment: widget.scrollAlignment,
          );
        }
      }
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
      _fadeoutTimer = null;
    });

    setState(() => _isDragInProcess = false);
  }
}
