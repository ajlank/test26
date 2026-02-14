import 'package:flutter/material.dart';

/// Model for defining a settings section in the DynamicSettingsDrawer
///
/// Each section represents an expandable card with a title, icon, and list of items.
///
/// Example usage:
/// ```dart
/// SettingsSection(
///   title: 'View Settings',
///   icon: SvgPath.icViews,
///   items: [
///     ShowArabicItem(),
///     ShowTranslationItem(),
///   ],
/// )
/// ```
class SettingsSection {
  const SettingsSection({
    required this.title,
    required this.icon,
    required this.items,
    this.initiallyExpanded = false,
  });

  /// The title displayed in the expandable header
  final String title;

  /// The SVG icon path for the header (use SvgPath constants)
  final String icon;

  /// List of settings item widgets to display in this section
  final List<Widget> items;

  /// Whether the section should be initially expanded
  final bool initiallyExpanded;
}
