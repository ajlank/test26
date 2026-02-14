import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class OptimizedPageView extends StatefulWidget {
  final IndexedWidgetBuilder itemBuilder;
  final int itemCount;
  final PageController? controller;
  final ValueChanged<int>? onPageChanged;
  final bool reverse;
  final ScrollPhysics? physics;
  final double velocityThreshold;
  final Widget? placeholder;

  const OptimizedPageView.builder({
    super.key,
    required this.itemBuilder,
    required this.itemCount,
    this.controller,
    this.onPageChanged,
    this.reverse = false,
    this.physics,
    this.velocityThreshold = 800.0,
    this.placeholder,
  });

  @override
  State<OptimizedPageView> createState() => _OptimizedPageViewState();
}

class _OptimizedPageViewState extends State<OptimizedPageView> {
  int _currentPage = 0;
  double _currentVelocity = 0.0;
  double _lastPosition = 0.0;
  DateTime _lastPositionTime = DateTime.now();
  int _dynamicPageRetention = 2;
  bool _isListenerAttached = false;
  bool _isDisposed = false;
  bool _isSwiping = false;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.controller?.initialPage ?? 0;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _attachScrollListener();
    });
  }

  void _attachScrollListener() {
    if (_isDisposed ||
        !mounted ||
        widget.controller == null ||
        _isListenerAttached) {
      return;
    }

    try {
      if (widget.controller!.hasClients) {
        widget.controller!.addListener(_onScrollUpdate);
        _isListenerAttached = true;
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!_isDisposed && mounted) {
            _attachScrollListener();
          }
        });
      }
    } catch (_) {}
  }

  @override
  void didUpdateWidget(OptimizedPageView oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      if (_isListenerAttached && oldWidget.controller != null) {
        oldWidget.controller!.removeListener(_onScrollUpdate);
        _isListenerAttached = false;
      }

      if (widget.controller != null && !_isListenerAttached) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _attachScrollListener();
        });
      }

      if (widget.controller != null) {
        _currentPage = widget.controller!.initialPage;
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;

    if (_isListenerAttached && widget.controller != null) {
      widget.controller!.removeListener(_onScrollUpdate);
      _isListenerAttached = false;
    }

    super.dispose();
  }

  void _onScrollUpdate() {
    if (_isDisposed || !mounted || widget.controller == null) return;

    try {
      if (!widget.controller!.hasClients) return;
    } catch (_) {
      return;
    }

    final double currentPosition = widget.controller!.offset;
    final DateTime currentTime = DateTime.now();
    final Duration timeDelta = currentTime.difference(_lastPositionTime);

    if (timeDelta.inMilliseconds > 0) {
      final double positionDelta = currentPosition - _lastPosition;
      _currentVelocity =
          positionDelta.abs() / (timeDelta.inMilliseconds / 1000.0);

      final wasNotSwiping = !_isSwiping;
      _isSwiping = _currentVelocity > 50.0;

      if (wasNotSwiping && _isSwiping) {
        setState(() {});
      }

      _updateDynamicPageRetention();
    }

    _lastPosition = currentPosition;
    _lastPositionTime = currentTime;
  }

  void _updateDynamicPageRetention() {
    final int newRetention;

    if (_currentVelocity > widget.velocityThreshold) {
      newRetention = 1;
    } else if (_currentVelocity > 400.0) {
      newRetention = 2;
    } else if (_currentVelocity > 100.0) {
      newRetention = 3;
    } else {
      newRetention = 4;
    }

    if (newRetention != _dynamicPageRetention) {
      _dynamicPageRetention = newRetention;
    }
  }

  void _onPageChanged(int page) {
    if (_isDisposed || !mounted) return;

    final previousPage = _currentPage;
    _currentPage = page;
    _currentVelocity = 0.0;
    _isSwiping = false;
    _lastPosition = (widget.controller != null && widget.controller!.hasClients)
        ? widget.controller!.offset
        : 0.0;
    _lastPositionTime = DateTime.now();

    if (previousPage != page) {
      setState(() {});
    }

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!_isDisposed && mounted) {
        widget.onPageChanged?.call(page);
      }
    });
  }

  bool _shouldKeepAlive(int index) {
    final int distance = (index - _currentPage).abs();
    if (distance == 0) return true;
    return distance <= _dynamicPageRetention;
  }

  bool _shouldShowPlaceholder(int index) {
    if (index == _currentPage) return false;
    return _isSwiping &&
        _currentVelocity > 600.0 &&
        (index - _currentPage).abs() > 1;
  }

  bool _shouldDeferBuild(int index) {
    if (index == _currentPage) return false;
    return _isSwiping && (index - _currentPage).abs() > 0;
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: widget.controller,
      onPageChanged: _onPageChanged,
      reverse: widget.reverse,
      physics:
          widget.physics ??
          const PageScrollPhysics(parent: ClampingScrollPhysics()),
      pageSnapping: true,
      allowImplicitScrolling: false,
      padEnds: false,
      itemCount: widget.itemCount,
      itemBuilder: (context, index) {
        return _OptimizedKeepAlive(
          key: ValueKey('page_$index'),
          keepAlive: _shouldKeepAlive(index),
          showPlaceholder: _shouldShowPlaceholder(index),
          deferBuild: _shouldDeferBuild(index),
          placeholder: widget.placeholder,
          child: widget.itemBuilder(context, index),
        );
      },
    );
  }
}

class _OptimizedKeepAlive extends StatefulWidget {
  final Widget child;
  final bool keepAlive;
  final bool showPlaceholder;
  final bool deferBuild;
  final Widget? placeholder;

  const _OptimizedKeepAlive({
    super.key,
    required this.child,
    required this.keepAlive,
    required this.showPlaceholder,
    this.deferBuild = false,
    this.placeholder,
  });

  @override
  State<_OptimizedKeepAlive> createState() => _OptimizedKeepAliveState();
}

class _OptimizedKeepAliveState extends State<_OptimizedKeepAlive>
    with AutomaticKeepAliveClientMixin {
  bool _hasBuiltChild = false;
  Widget? _cachedChild;

  @override
  bool get wantKeepAlive => widget.keepAlive;

  @override
  void initState() {
    super.initState();
    if (!widget.deferBuild) {
      _hasBuiltChild = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (widget.showPlaceholder && !_hasBuiltChild) {
      return widget.placeholder ?? _buildDefaultPlaceholder(context);
    }

    if (!_hasBuiltChild && widget.deferBuild) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _hasBuiltChild = true;
          });
        }
      });
      return widget.placeholder ?? _buildDefaultPlaceholder(context);
    }

    _hasBuiltChild = true;
    _cachedChild = widget.child;
    return RepaintBoundary(child: _cachedChild!);
  }

  Widget _buildDefaultPlaceholder(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: const Center(child: CircularProgressIndicator.adaptive()),
    );
  }

  @override
  void didUpdateWidget(_OptimizedKeepAlive oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keepAlive != widget.keepAlive) {
      updateKeepAlive();
    }
    if (!widget.deferBuild && !_hasBuiltChild) {
      _hasBuiltChild = true;
    }
  }
}
