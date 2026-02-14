import 'package:flutter/material.dart';
import 'base_animation_state.dart';

class BounceInDown extends StatefulWidget {
  const BounceInDown({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.delay = Duration.zero,
    this.controller,
    this.manualTrigger = false,
    this.animate = true,
    this.from = 75,
  }) : assert(
         manualTrigger == false || controller != null,
         'If you want to use manualTrigger:true, \n\n'
         'Then you must provide the controller property, that is a callback like:\n\n'
         ' ( controller: AnimationController) => yourController = controller \n\n',
       );

  final Widget child;
  final Duration duration;
  final Duration delay;
  final void Function(AnimationController)? controller;
  final bool manualTrigger;
  final bool animate;
  final double from;

  @override
  BounceInDownState createState() => BounceInDownState();
}

class BounceInDownState extends BaseAnimationState<BounceInDown> {
  late Animation<double> animation;
  late Animation<double> opacity;

  @override
  Duration get duration => widget.duration;

  @override
  Duration get delay => widget.delay;

  @override
  bool get manualTrigger => widget.manualTrigger;

  @override
  bool get animate => widget.animate;

  @override
  void Function(AnimationController)? get controllerCallback =>
      widget.controller;

  @override
  void initializeAnimations() {
    opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller!, curve: const Interval(0, 0.65)),
    );

    animation = Tween<double>(
      begin: widget.from * -1,
      end: 0,
    ).animate(CurvedAnimation(parent: controller!, curve: Curves.bounceOut));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.animate && widget.delay.inMilliseconds == 0) {
      controller?.forward();
    }

    if (!widget.animate) {
      controller?.animateBack(0);
    }

    return AnimatedBuilder(
      animation: controller!,
      builder: (BuildContext context, Widget? child) {
        return Transform.translate(
          offset: Offset(0, animation.value),
          child: Opacity(opacity: opacity.value, child: widget.child),
        );
      },
    );
  }
}

class BounceInUp extends StatelessWidget {
  const BounceInUp({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.delay = Duration.zero,
    this.controller,
    this.manualTrigger = false,
    this.animate = true,
    this.from = 75,
  }) : assert(
         manualTrigger == false || controller != null,
         'If you want to use manualTrigger:true, \n\n'
         'Then you must provide the controller property, that is a callback like:\n\n'
         ' ( controller: AnimationController) => yourController = controller \n\n',
       );

  final Widget child;
  final Duration duration;
  final Duration delay;
  final void Function(AnimationController)? controller;
  final bool manualTrigger;
  final bool animate;
  final double from;

  @override
  Widget build(BuildContext context) => BounceInDown(
    duration: duration,
    delay: delay,
    controller: controller,
    manualTrigger: manualTrigger,
    animate: animate,
    from: from * -1,
    child: child,
  );
}
