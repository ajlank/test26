import 'package:one_ummah/shared/components/navigation/reusable_bottom_navigation/models/nav_item.dart';
import 'package:one_ummah/shared/components/navigation/reusable_bottom_navigation/src/nav_destination_item.dart';
import 'package:flutter/material.dart';

class ReusableNavigationBar extends StatelessWidget {
  const ReusableNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.navItems,
    this.backgroundColor,
    this.indicatorColor,
    this.borderColor,
    this.showBorder = true,
    this.iconSize = 24,
    this.labelTextStyle,
    this.selectedLabelTextStyle,
    this.labelColor,
    this.selectedLabelColor,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavItem> navItems;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Color? borderColor;
  final bool showBorder;
  final double iconSize;
  final TextStyle? labelTextStyle;
  final TextStyle? selectedLabelTextStyle;
  final Color? labelColor;
  final Color? selectedLabelColor;

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? Theme.of(context).colorScheme.surface;
    final borderCol =
        borderColor ??
        Theme.of(context).colorScheme.primary.withValues(alpha: 0.1);
    final indicatorCol =
        indicatorColor ??
        Theme.of(context).colorScheme.primary.withValues(alpha: 0.1);

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: showBorder ? Border(top: BorderSide(color: borderCol)) : null,
      ),
      child: NavigationBar(
        backgroundColor: bgColor,
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        indicatorColor: indicatorCol,
        destinations: navItems
            .asMap()
            .entries
            .map(
              (entry) => NavDestinationItem(
                index: entry.key,
                selectedIndex: selectedIndex,
                navItem: entry.value,
                iconSize: iconSize,
                labelTextStyle: labelTextStyle,
                selectedLabelTextStyle: selectedLabelTextStyle,
                labelColor: labelColor,
                selectedLabelColor: selectedLabelColor,
              ),
            )
            .toList(),
      ),
    );
  }
}
