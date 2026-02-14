import 'package:flutter/material.dart';

class NavItem {
  final String outlineSvgIcon;
  final String fillSvgIcon;
  final String label;
  final String? tooltip;
  final TextStyle? labelTextStyle;
  final TextStyle? selectedLabelTextStyle;
  final Color? labelColor;
  final Color? selectedLabelColor;

  const NavItem({
    required this.outlineSvgIcon,
    required this.fillSvgIcon,
    required this.label,
    this.tooltip,
    this.labelTextStyle,
    this.selectedLabelTextStyle,
    this.labelColor,
    this.selectedLabelColor,
  });
}
