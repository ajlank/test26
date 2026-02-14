import 'package:flutter/material.dart';

/// A persistent header delegate for creating a sticky spacer/gap
/// that appears above the tab bar when scrolled.
///
/// This creates a colored strip at the top that provides visual separation
/// between the status bar area and the pinned tab bar.
class StickySpacerDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Color backgroundColor;

  StickySpacerDelegate({
    required this.height,
    required this.backgroundColor,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: backgroundColor);
  }

  @override
  bool shouldRebuild(StickySpacerDelegate oldDelegate) {
    return height != oldDelegate.height ||
        backgroundColor != oldDelegate.backgroundColor;
  }
}

/// A persistent header delegate for creating sticky tab bar
/// in the Tafsir details page.
///
/// This delegate handles the tab bar with rounded top corners and card background.
class TafsirTabBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget tabBar;
  final Color cardBackgroundColor;
  final double tabBarHeight;
  final EdgeInsets horizontalPadding;

  TafsirTabBarDelegate({
    required this.tabBar,
    required this.cardBackgroundColor,
    this.tabBarHeight = 48.0,
    this.horizontalPadding = const EdgeInsets.symmetric(horizontal: 12.0),
  });

  @override
  double get minExtent => tabBarHeight;

  @override
  double get maxExtent => tabBarHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Padding(
      padding: horizontalPadding,
      child: Container(
        decoration: BoxDecoration(
          color: cardBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(12.0),
          ),
        ),
        child: tabBar,
      ),
    );
  }

  @override
  bool shouldRebuild(TafsirTabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar ||
        cardBackgroundColor != oldDelegate.cardBackgroundColor ||
        tabBarHeight != oldDelegate.tabBarHeight ||
        horizontalPadding != oldDelegate.horizontalPadding;
  }
}
