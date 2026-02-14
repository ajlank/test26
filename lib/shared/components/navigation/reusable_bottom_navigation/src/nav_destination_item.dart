import 'package:one_ummah/shared/components/navigation/reusable_bottom_navigation/models/nav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NavDestinationItem extends StatelessWidget {
  const NavDestinationItem({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.navItem,
    this.iconSize = 24,
    this.labelTextStyle,
    this.selectedLabelTextStyle,
    this.labelColor,
    this.selectedLabelColor,
  });

  final int index;
  final int selectedIndex;
  final NavItem navItem;
  final double iconSize;
  final TextStyle? labelTextStyle;
  final TextStyle? selectedLabelTextStyle;
  final Color? labelColor;
  final Color? selectedLabelColor;

  TextStyle _getLabelStyle(BuildContext context) {
    final isSelected = selectedIndex == index;
    final theme = Theme.of(context);
    final defaultStyle = theme.textTheme.labelMedium;

    if (isSelected) {
      return selectedLabelTextStyle?.copyWith(
            color: selectedLabelColor ?? selectedLabelTextStyle?.color,
          ) ??
          defaultStyle?.copyWith(
            color: selectedLabelColor ?? theme.colorScheme.onSurface,
          ) ??
          (theme.textTheme.labelSmall?.copyWith(
                color: selectedLabelColor ?? theme.colorScheme.primary,
              ) ??
              const TextStyle());
    } else {
      return labelTextStyle?.copyWith(
            color: labelColor ?? labelTextStyle?.color,
          ) ??
          defaultStyle?.copyWith(
            color: labelColor ?? theme.colorScheme.onSurfaceVariant,
          ) ??
          (theme.textTheme.labelSmall?.copyWith(
                color: labelColor ?? theme.colorScheme.onSurfaceVariant,
              ) ??
              const TextStyle());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        navigationBarTheme: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return _getLabelStyle(context);
          }),
        ),
      ),
      child: NavigationDestination(
        icon: SvgPicture.asset(
          selectedIndex == index ? navItem.fillSvgIcon : navItem.outlineSvgIcon,
          height: iconSize,
          width: iconSize,
        ),
        label: navItem.label,
        tooltip: navItem.tooltip ?? '',
      ),
    );
  }
}
