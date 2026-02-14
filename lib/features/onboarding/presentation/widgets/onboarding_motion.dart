import 'package:flutter/material.dart';

/// Element entrance motion for onboarding elements.
///
/// This intentionally does NOT animate the whole page transition; it only
/// animates the wrapped element when [play] becomes true.
class OnboardingReveal extends StatefulWidget {
  final bool play;
  final Widget child;

  /// Initial transform values when the item is "hidden".
  final double fromDx;
  final double fromDy;
  final double fromScale;

  final Curve curve;
  final Alignment scaleAlignment;
  final Duration duration;
  final Duration delay;

  const OnboardingReveal({
    super.key,
    required this.play,
    required this.child,
    this.fromDx = 0,
    this.fromDy = 24,
    this.fromScale = 0.98,
    this.curve = Curves.easeOutCubic,
    this.scaleAlignment = Alignment.center,
    this.duration = const Duration(milliseconds: 520),
    this.delay = Duration.zero,
  });

  @override
  State<OnboardingReveal> createState() => _OnboardingRevealState();
}

class _OnboardingRevealState extends State<OnboardingReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late CurvedAnimation _curved;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _curved = CurvedAnimation(parent: _controller, curve: widget.curve);

    if (widget.play) {
      _start();
    }
  }

  @override
  void didUpdateWidget(covariant OnboardingReveal oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (oldWidget.curve != widget.curve) {
      _curved = CurvedAnimation(parent: _controller, curve: widget.curve);
    }

    if (!oldWidget.play && widget.play) {
      _start();
    }
  }

  Future<void> _start() async {
    _controller.value = 0;
    if (widget.delay > Duration.zero) {
      await Future<void>.delayed(widget.delay);
      if (!mounted || !widget.play) return;
    }
    await _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = _curved.value;
        final opacity = t;
        final dx = widget.fromDx * (1 - t);
        final dy = widget.fromDy * (1 - t);
        final scale = widget.fromScale + (1 - widget.fromScale) * t;

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.scale(
              alignment: widget.scaleAlignment,
              scale: scale,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
