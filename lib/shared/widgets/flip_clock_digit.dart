import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/static/ui_const.dart';

/// A flip clock digit widget that animates number changes with a 3D flip effect.
/// Similar to airport departure board flip displays.
class FlipClockDigit extends StatefulWidget {
  /// The current value to display (typically "0"-"9" or "00"-"59")
  final String value;

  /// Height of the digit card
  final double height;

  /// Width of the digit card
  final double width;

  /// Text style for the digit
  final TextStyle? textStyle;

  /// Background color of the card
  final Color backgroundColor;

  /// Duration of the flip animation
  final Duration duration;

  const FlipClockDigit({
    super.key,
    required this.value,
    this.height = 50,
    this.width = 40,
    this.textStyle,
    this.backgroundColor = const Color(0x33FFFFFF),
    this.duration = AnimationDurations.normal,
  });

  @override
  State<FlipClockDigit> createState() => _FlipClockDigitState();
}

class _FlipClockDigitState extends State<FlipClockDigit>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _flipAnimation;

  String _currentValue = '';
  String _nextValue = '';
  bool _isFlipping = false;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
    _nextValue = widget.value;

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _flipAnimation = Tween<double>(
      begin: 0.0,
      end: math.pi / 2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.addStatusListener(_onAnimationStatus);
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      setState(() {
        _currentValue = _nextValue;
        _isFlipping = false;
      });
      _controller.reset();
    }
  }

  @override
  void didUpdateWidget(FlipClockDigit oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.value != widget.value && !_isFlipping) {
      _nextValue = widget.value;
      _isFlipping = true;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = widget.textStyle ??
        TextStyle(
          fontSize: widget.height * 0.6,
          fontWeight: FontWeight.bold,
          color: AppColor.white,
        );

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Stack(
        children: [
          // Bottom static card (shows next value)
          _buildCard(
            value: _nextValue,
            textStyle: textStyle,
            isTop: false,
          ),

          // Top static card (shows current value upper half)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: widget.height / 2,
            child: _buildHalfCard(
              value: _currentValue,
              textStyle: textStyle,
              isTop: true,
              isStatic: true,
            ),
          ),

          // Animated flipping card
          if (_isFlipping)
            AnimatedBuilder(
              animation: _flipAnimation,
              builder: (context, child) {
                final angle = _flipAnimation.value;
                final isFirstHalf = angle < math.pi / 4;

                return Positioned(
                  top: isFirstHalf ? 0 : widget.height / 2,
                  left: 0,
                  right: 0,
                  height: widget.height / 2,
                  child: Transform(
                    alignment: isFirstHalf
                        ? Alignment.bottomCenter
                        : Alignment.topCenter,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.002) // Perspective
                      ..rotateX(isFirstHalf ? -angle : (math.pi / 2 - angle)),
                    child: _buildHalfCard(
                      value: isFirstHalf ? _currentValue : _nextValue,
                      textStyle: textStyle,
                      isTop: isFirstHalf,
                      isStatic: false,
                      shadowOpacity: (angle / (math.pi / 2)) * 0.3,
                    ),
                  ),
                );
              },
            ),

          // Center divider line
          Positioned(
            top: widget.height / 2 - 0.5,
            left: 0,
            right: 0,
            child: Container(
              height: 1,
              color: AppColor.black.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String value,
    required TextStyle textStyle,
    required bool isTop,
  }) {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: radius8,
      ),
      child: Center(
        child: Text(
          value,
          style: textStyle,
        ),
      ),
    );
  }

  Widget _buildHalfCard({
    required String value,
    required TextStyle textStyle,
    required bool isTop,
    required bool isStatic,
    double shadowOpacity = 0.0,
  }) {
    return ClipRect(
      child: Align(
        alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: isTop
                ? const BorderRadius.only(
                    topLeft: Radius.circular(eightPx),
                    topRight: Radius.circular(eightPx),
                  )
                : const BorderRadius.only(
                    bottomLeft: Radius.circular(eightPx),
                    bottomRight: Radius.circular(eightPx),
                  ),
            boxShadow: shadowOpacity > 0
                ? [
                    BoxShadow(
                      color: AppColor.black.withValues(alpha: shadowOpacity),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              value,
              style: textStyle,
            ),
          ),
        ),
      ),
    );
  }
}

/// A pair of flip digits for displaying two-digit numbers (00-59)
class FlipClockDigitPair extends StatelessWidget {
  /// The value to display (0-59)
  final int value;

  /// Height of each digit card
  final double height;

  /// Width of each digit card
  final double width;

  /// Text style for the digits
  final TextStyle? textStyle;

  /// Background color of the cards
  final Color backgroundColor;

  /// Duration of the flip animation
  final Duration duration;

  /// Gap between the two digits
  final double gap;

  const FlipClockDigitPair({
    super.key,
    required this.value,
    this.height = 50,
    this.width = 28,
    this.textStyle,
    this.backgroundColor = const Color(0x33FFFFFF),
    this.duration = AnimationDurations.normal,
    this.gap = 2,
  });

  @override
  Widget build(BuildContext context) {
    final paddedValue = value.toString().padLeft(2, '0');
    final tens = paddedValue[0];
    final ones = paddedValue[1];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FlipClockDigit(
          value: tens,
          height: height,
          width: width,
          textStyle: textStyle,
          backgroundColor: backgroundColor,
          duration: duration,
        ),
        SizedBox(width: gap),
        FlipClockDigit(
          value: ones,
          height: height,
          width: width,
          textStyle: textStyle,
          backgroundColor: backgroundColor,
          duration: duration,
        ),
      ],
    );
  }
}
