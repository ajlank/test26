import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.tabController,
    this.onTap,
    this.height = 50,
    this.borderRadius = 30,
    this.indicatorBorderRadius = 27,
    this.border,
    this.indicatorPadding = const EdgeInsets.all(5),
    this.labelPadding = const EdgeInsets.only(top: 3),
    this.selectedFontSize = 13,
    this.unselectedFontSize = 13,
    this.selectedFontWeight = FontWeight.w600,
    this.unselectedFontWeight = FontWeight.w600,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    this.unselectedLabelColor,
    this.labelColor,
    this.indicatorAnimation = TabIndicatorAnimation.elastic,
    this.physics,
  });

  final List<Widget> tabs;
  final TabController tabController;
  final void Function(int)? onTap;

  final double height;
  final double borderRadius;
  final double indicatorBorderRadius;
  final EdgeInsetsGeometry indicatorPadding;
  final EdgeInsetsGeometry labelPadding;
  final double selectedFontSize;
  final double unselectedFontSize;
  final FontWeight selectedFontWeight;
  final FontWeight unselectedFontWeight;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? unselectedLabelColor;
  final Color? labelColor;
  final TabIndicatorAnimation indicatorAnimation;
  final ScrollPhysics? physics;
  final Border? border;

  List<Widget> _buildTabs(int selectedIndex, double tabHeight) {
    if (unselectedColor == null) return tabs;

    // Calculate the actual indicator height (total height - vertical padding)
    final verticalPadding = indicatorPadding.vertical;
    final indicatorHeight = tabHeight - verticalPadding;

    return tabs.asMap().entries.map((entry) {
      final index = entry.key;
      final tab = entry.value;
      final isSelected = index == selectedIndex;

      return Center(
        child: Container(
          height: indicatorHeight,
          decoration: BoxDecoration(
            color: isSelected ? Colors.transparent : unselectedColor,
            borderRadius: BorderRadius.circular(indicatorBorderRadius),
          ),
          alignment: Alignment.center,
          child: tab,
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColor = context.colors;
    final screenWidth = MediaQuery.of(context).size.width;

    // Use theme colors as defaults
    final resolvedBackgroundColor =
        backgroundColor ?? themeColor.primaryColor10;
    final resolvedSelectedColor = selectedColor ?? themeColor.primaryColor;
    final resolvedUnselectedLabelColor =
        unselectedLabelColor ?? themeColor.textPrimaryColor;
    final resolvedLabelColor = labelColor ?? themeColor.buttonTextColor;

    return Container(
      height: height,
      width: screenWidth,
      decoration: BoxDecoration(
        color: resolvedBackgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border ?? Border(),
      ),
      child: tabController.length > 0
          ? ListenableBuilder(
              listenable: tabController,
              builder: (context, _) {
                return TabBar(
                  dividerColor: Colors.transparent,
                  indicatorAnimation: indicatorAnimation,
                  onTap: onTap,
                  splashFactory: NoSplash.splashFactory,
                  indicatorPadding: indicatorPadding,
                  indicator: BoxDecoration(
                    color: resolvedSelectedColor,
                    borderRadius: BorderRadius.circular(indicatorBorderRadius),
                  ),
                  unselectedLabelColor: resolvedUnselectedLabelColor,
                  labelColor: resolvedLabelColor,
                  indicatorColor: theme.appBarTheme.backgroundColor,
                  unselectedLabelStyle: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: unselectedFontWeight,
                    fontSize: unselectedFontSize,
                    color: resolvedUnselectedLabelColor,
                  ),
                  labelStyle: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: selectedFontWeight,
                    fontSize: selectedFontSize,
                    color: resolvedLabelColor,
                  ),
                  labelPadding: labelPadding,
                  tabs: _buildTabs(tabController.index, height),
                  controller: tabController,
                  indicatorSize: TabBarIndicatorSize.tab,
                  physics: physics ?? const ClampingScrollPhysics(),
                );
              },
            )
          : const SizedBox.shrink(),
    );
  }
}
