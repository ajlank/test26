import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';
import 'package:flutter/material.dart';

class SelectableColorItem extends StatelessWidget {
  const SelectableColorItem({
    super.key,
    required this.currentColor,
    required this.isSelected,
    required this.onColorSelected,
    this.itemSpacing = 12.0,
    this.borderRadius = 6.0,
    this.iconSize = 20.0,
    this.animationDuration = const Duration(milliseconds: 200),
  });

  final Color currentColor;
  final bool isSelected;
  final Function(Color) onColorSelected;
  final double itemSpacing;
  final double borderRadius;
  final double iconSize;
  final Duration animationDuration;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: OnTapWidget(
        onTap: () => onColorSelected(currentColor),
        child: Container(
          margin: EdgeInsets.only(right: itemSpacing, bottom: itemSpacing),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: currentColor,
          ),
          child: isSelected
              ? _OptimizedCheckAnimation(
                  duration: animationDuration,
                  child: Icon(
                    Icons.check_circle,
                    size: iconSize,
                    color: Colors.white,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

class _OptimizedCheckAnimation extends StatefulWidget {
  const _OptimizedCheckAnimation({required this.child, required this.duration});

  final Widget child;
  final Duration duration;

  @override
  State<_OptimizedCheckAnimation> createState() =>
      _OptimizedCheckAnimationState();
}

class _OptimizedCheckAnimationState extends State<_OptimizedCheckAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _controller.forward();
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
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(opacity: _opacityAnimation.value, child: widget.child),
        );
      },
    );
  }
}
