import 'package:flutter/material.dart';

/// A persistent header delegate for creating sticky tabs in CustomScrollView
class StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final Color backgroundColor;
  final double height;
  final EdgeInsetsGeometry padding;

  StickyTabBarDelegate({
    required this.child,
    required this.backgroundColor,
    this.height = 64.0, // Default height: 50 (tab height) + 14 (padding)
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
  });

  @override
  double get minExtent =>
      50.0 + (padding as EdgeInsets).top + (padding as EdgeInsets).bottom;

  @override
  double get maxExtent =>
      50.0 + (padding as EdgeInsets).top + (padding as EdgeInsets).bottom;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: backgroundColor, padding: padding, child: child);
  }

  @override
  bool shouldRebuild(StickyTabBarDelegate oldDelegate) {
    return child != oldDelegate.child ||
        backgroundColor != oldDelegate.backgroundColor ||
        height != oldDelegate.height ||
        padding != oldDelegate.padding;
  }
}
