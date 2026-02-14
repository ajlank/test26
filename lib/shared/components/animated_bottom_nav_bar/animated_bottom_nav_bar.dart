import 'package:flutter/material.dart';
import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// A wrapper widget that animates the visibility of a bottom navigation bar
///
/// Uses AnimatedContainer with ClipRect and Align for smooth height transitions
/// when hiding or showing the bottom navigation bar based on scroll direction
class AnimatedBottomNavBar extends StatelessWidget {
  /// The child widget (typically a bottom navigation bar)
  final Widget child;

  /// Whether the bottom navigation bar is visible
  final bool isVisible;

  /// Animation duration (default: 200ms)
  final Duration? duration;

  /// Animation curve (default: Curves.easeInOut)
  final Curve? curve;

  const AnimatedBottomNavBar({
    super.key,
    required this.child,
    required this.isVisible,
    this.duration,
    this.curve,
  });

  /// Default animation duration
  static const Duration _defaultDuration = AnimationDurations.quick;

  /// Default animation curve
  static const Curve _defaultCurve = Curves.easeInOut;

  @override
  Widget build(BuildContext context) {
    final Duration effectiveDuration = duration ?? _defaultDuration;
    final Curve effectiveCurve = curve ?? _defaultCurve;

    return AnimatedContainer(
      duration: effectiveDuration,
      curve: effectiveCurve,
      height: isVisible ? null : zeroPx,
      child: ClipRect(
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: isVisible ? onePx : zeroPx,
          child: child,
        ),
      ),
    );
  }
}
