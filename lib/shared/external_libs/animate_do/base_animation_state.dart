import 'package:flutter/material.dart';

abstract class BaseAnimationState<T extends StatefulWidget> extends State<T>
    with SingleTickerProviderStateMixin {
  AnimationController? controller;
  bool disposed = false;

  Duration get duration;

  Duration get delay;

  bool get manualTrigger;

  bool get animate;

  void Function(AnimationController)? get controllerCallback;

  @override
  void dispose() {
    disposed = true;
    controller!.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    controller = AnimationController(duration: duration, vsync: this);

    initializeAnimations();

    if (!manualTrigger && animate) {
      Future.delayed(delay, () {
        if (!disposed) {
          controller?.forward();
        }
      });
    }

    if (controllerCallback is Function) {
      controllerCallback!(controller!);
    }
  }

  void initializeAnimations();
}
