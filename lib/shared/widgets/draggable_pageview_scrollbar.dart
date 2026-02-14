import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

typedef ScrollThumbBuilder =
    Widget Function(
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double height,
    );

class DraggablePageViewScrollbar extends StatefulWidget {
  final Widget child;
  final PageController controller;
  final int itemCount;
  final ScrollThumbBuilder scrollThumbBuilder;
  final double heightScrollThumb;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final Duration scrollbarAnimationDuration;
  final Duration scrollbarTimeToFade;
  final bool alwaysVisibleScrollThumb;
  final void Function({required bool dragging})? onDragging;

  const DraggablePageViewScrollbar({
    super.key,
    required this.child,
    required this.controller,
    required this.itemCount,
    required this.scrollThumbBuilder,
    this.heightScrollThumb = 60.0,
    this.backgroundColor = Colors.white,
    this.padding,
    this.scrollbarAnimationDuration = const Duration(milliseconds: 300),
    this.scrollbarTimeToFade = const Duration(milliseconds: 600),
    this.alwaysVisibleScrollThumb = false,
    this.onDragging,
  });

  @override
  State<DraggablePageViewScrollbar> createState() =>
      _DraggablePageViewScrollbarState();
}

class _DraggablePageViewScrollbarState extends State<DraggablePageViewScrollbar>
    with TickerProviderStateMixin {
  BoxConstraints? _constraints;
  late double _barOffset;
  late bool _isDragInProcess;

  late AnimationController _thumbAnimationController;
  late Animation<double> _thumbAnimation;
  Timer? _fadeoutTimer;

  Timer? _dragUpdateTimer;
  double? _cachedBarMaxExtent;
  int? _lastJumpIndex;

  @override
  void initState() {
    super.initState();
    _barOffset = 0.0;
    _isDragInProcess = false;

    _thumbAnimationController = AnimationController(
      vsync: this,
      duration: widget.scrollbarAnimationDuration,
    );

    _thumbAnimation = CurvedAnimation(
      parent: _thumbAnimationController,
      curve: Curves.fastOutSlowIn,
    );

    widget.controller.addListener(_onPageControllerUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onPageControllerUpdate);
    _thumbAnimationController.dispose();
    _fadeoutTimer?.cancel();
    _dragUpdateTimer?.cancel();
    super.dispose();
  }

  double get barMaxScrollExtent {
    if (_cachedBarMaxExtent != null) return _cachedBarMaxExtent!;
    if (_constraints == null) return 0;
    _cachedBarMaxExtent =
        (_constraints!.maxHeight - widget.heightScrollThumb - 100).clamp(
          0,
          double.infinity,
        );
    return _cachedBarMaxExtent!;
  }

  double get barMinScrollExtent => 0;

  void _onPageControllerUpdate() {
    if (_isDragInProcess) return;
    if (!widget.controller.hasClients) return;

    final currentPage = widget.controller.page ?? 0;
    final pageRatio = widget.itemCount > 1
        ? currentPage / (widget.itemCount - 1)
        : 0.0;
    final newBarOffset = (pageRatio * barMaxScrollExtent).clamp(
      barMinScrollExtent,
      barMaxScrollExtent,
    );

    if ((newBarOffset - _barOffset).abs() > 2.0) {
      setState(() {
        _barOffset = newBarOffset;
      });

      if (_thumbAnimationController.status != AnimationStatus.forward) {
        _thumbAnimationController.forward();
      }

      _fadeoutTimer?.cancel();
      _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
        if (mounted) {
          _thumbAnimationController.reverse();
          _fadeoutTimer = null;
        }
      });
    }
  }

  void _scheduleDragUpdate() {
    _dragUpdateTimer?.cancel();
    _dragUpdateTimer = Timer(const Duration(milliseconds: 16), () {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _onVerticalDragStart(DragStartDetails details) {
    widget.onDragging?.call(dragging: true);
    setState(() {
      _isDragInProcess = true;
      _fadeoutTimer?.cancel();
      final double indexRatio = barMaxScrollExtent > 0
          ? _barOffset / barMaxScrollExtent
          : 0;
      _lastJumpIndex = (indexRatio * (widget.itemCount - 1))
          .clamp(0, widget.itemCount - 1)
          .toInt();
    });
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    widget.onDragging?.call(dragging: true);

    if (!widget.controller.hasClients) return;
    if (!_isDragInProcess) return;

    _barOffset = (_barOffset + details.delta.dy).clamp(
      barMinScrollExtent,
      barMaxScrollExtent,
    );

    final double indexRatio = barMaxScrollExtent > 0
        ? _barOffset / barMaxScrollExtent
        : 0;
    final int targetIndex = (indexRatio * (widget.itemCount - 1))
        .clamp(0, widget.itemCount - 1)
        .toInt();

    if (_lastJumpIndex == null || (targetIndex - _lastJumpIndex!).abs() >= 1) {
      _lastJumpIndex = targetIndex;
      widget.controller.jumpToPage(targetIndex);
    }

    if (_thumbAnimationController.status != AnimationStatus.forward) {
      setState(() {
        _thumbAnimationController.forward();
      });
    }

    _scheduleDragUpdate();
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    widget.onDragging?.call(dragging: false);
    _fadeoutTimer = Timer(widget.scrollbarTimeToFade, () {
      if (mounted && !widget.alwaysVisibleScrollThumb) {
        _thumbAnimationController.reverse();
      }
      _fadeoutTimer = null;
    });

    setState(() {
      _isDragInProcess = false;
      _lastJumpIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (_constraints != constraints) {
          _constraints = constraints;
          _cachedBarMaxExtent = null;
        }

        return Stack(
          children: <Widget>[
            RepaintBoundary(child: widget.child),
            if (barMaxScrollExtent > 0 && widget.itemCount > 1)
              RepaintBoundary(
                child: GestureDetector(
                  onVerticalDragStart: _onVerticalDragStart,
                  onVerticalDragUpdate: _onVerticalDragUpdate,
                  onVerticalDragEnd: _onVerticalDragEnd,
                  child: Container(
                    alignment: Alignment.topRight,
                    margin: EdgeInsets.only(top: max(0, _barOffset + 50)),
                    padding: widget.padding,
                    child: widget.scrollThumbBuilder(
                      widget.backgroundColor,
                      _thumbAnimation,
                      widget.heightScrollThumb,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class SlideFadeTransition extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;

  const SlideFadeTransition({
    super.key,
    required this.animation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.3, 0),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}
