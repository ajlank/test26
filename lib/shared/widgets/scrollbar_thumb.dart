import 'package:flutter/material.dart';
import 'package:one_ummah/shared/widgets/draggable_pageview_scrollbar.dart';

class ScrollbarThumb extends StatelessWidget {
  final Color color;
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const ScrollbarThumb({
    super.key,
    required this.color,
    this.width = 16,
    this.height = 40,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: borderRadius),
      child: Center(
        child: Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }

  static ScrollThumbBuilder builder({
    required Color color,
    double width = 16,
    double height = 40,
    bool alwaysVisible = false,
  }) {
    return (
      Color backgroundColor,
      Animation<double> thumbAnimation,
      double thumbHeight,
    ) {
      final thumb = ScrollbarThumb(color: color, width: width, height: height);

      if (alwaysVisible) {
        return thumb;
      }

      return SlideFadeTransition(animation: thumbAnimation, child: thumb);
    };
  }
}
