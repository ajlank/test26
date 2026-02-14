import 'package:flutter/material.dart';

class SlideFadeTransition extends StatelessWidget {
  const SlideFadeTransition({
    super.key,
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      key: const Key('SlideFadeTransitionAnimatedBuilder'),
      animation: animation,
      builder: (context, child) => animation.value == 0.0
          ? const SizedBox.shrink()
          : (child ?? const SizedBox.shrink()),
      child: SlideTransition(
        key: const Key('SlideFadeTransitionSlideTransition'),
        position: Tween(
          begin: const Offset(0.3, 0),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
    );
  }
}
