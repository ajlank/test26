import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/expandable/expandable_widget/expandable_widget_export.dart';
import 'package:one_ummah/shared/components/settings_items/settings_section.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Dynamic Settings Drawer - Fully composable settings panel
///
/// This drawer accepts a list of [SettingsSection] to render.
/// Each section is an expandable card with custom items.
///
/// Example usage:
/// ```dart
/// DynamicSettingsDrawer(
///   sections: [
///     SettingsSection(
///       title: 'View Settings',
///       icon: SvgPath.icViews,
///       items: [
///         ShowArabicItem(),
///         ShowTranslationItem(),
///         TajweedItem(),
///       ],
///     ),
///     SettingsSection(
///       title: 'Font Settings',
///       icon: SvgPath.icFont,
///       items: [
///         FontPreviewItem(),
///         ArabicFontSizeItem(),
///       ],
///     ),
///   ],
/// )
/// ```
class DynamicSettingsDrawer extends StatefulWidget {
  const DynamicSettingsDrawer({
    super.key,
    required this.sections,
    this.topPadding,
  });

  /// List of settings sections to display in the drawer
  final List<SettingsSection> sections;

  /// Optional top padding to align with content (e.g., app bar height + status bar)
  /// If null, uses default padding of sixteenPx
  final double? topPadding;

  @override
  State<DynamicSettingsDrawer> createState() => _DynamicSettingsDrawerState();
}

class _DynamicSettingsDrawerState extends State<DynamicSettingsDrawer> {
  /// Map of section title to expansion state
  late Map<String, bool> _expansionStates;

  @override
  void initState() {
    super.initState();
    _initExpansionStates();
  }

  @override
  void didUpdateWidget(DynamicSettingsDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Merge expansion states instead of reinitializing
    // This preserves existing expansion states while handling section changes
    _mergeExpansionStates();
  }

  /// Merges expansion states for new/changed sections without resetting existing ones
  /// This prevents the issue where changing a setting inside an expanded section
  /// would cause the section to collapse
  void _mergeExpansionStates() {
    // Add any new sections that don't exist in current state
    for (final SettingsSection section in widget.sections) {
      _expansionStates.putIfAbsent(
        section.title,
        () => section.initiallyExpanded,
      );
    }

    // Remove sections that no longer exist
    final Set<String> currentTitles = widget.sections
        .map((s) => s.title)
        .toSet();
    _expansionStates.removeWhere((title, _) => !currentTitles.contains(title));
  }

  /// Initializes expansion states with accordion behavior.
  /// Only the first section with `initiallyExpanded: true` will be expanded.
  void _initExpansionStates() {
    bool hasExpandedSection = false;
    _expansionStates = {};

    for (final SettingsSection section in widget.sections) {
      if (section.initiallyExpanded && !hasExpandedSection) {
        _expansionStates[section.title] = true;
        hasExpandedSection = true;
      } else {
        _expansionStates[section.title] = false;
      }
    }
  }

  /// Toggles a section with accordion behavior.
  /// Only one section can be expanded at a time.
  /// When a section is expanded, all other sections are automatically collapsed.
  void _toggleExpansion(String sectionTitle) {
    setState(() {
      final bool isCurrentlyExpanded = _expansionStates[sectionTitle] ?? false;

      // Collapse all sections first
      for (final String key in _expansionStates.keys) {
        _expansionStates[key] = false;
      }

      // If the tapped section was closed, expand it
      if (!isCurrentlyExpanded) {
        _expansionStates[sectionTitle] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    // Bottom padding: extra scroll breathing room + safe area bottom
    final double bottomPadding = seventyFivePx + mediaQuery.padding.bottom;
    // Top padding: use provided value or default to tenPx
    final double topPadding = widget.topPadding ?? tenPx;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        top: topPadding,
        bottom: bottomPadding,
        right: tenPx,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < widget.sections.length; i++) ...[
            if (i > 0) gapH16,
            _SettingsSectionWidget(
              section: widget.sections[i],
              isExpanded: _expansionStates[widget.sections[i].title] ?? false,
              onToggle: () => _toggleExpansion(widget.sections[i].title),
            ),
          ],
        ],
      ),
    );
  }
}

/// Internal widget for rendering a single settings section
class _SettingsSectionWidget extends StatelessWidget {
  const _SettingsSectionWidget({
    required this.section,
    required this.isExpanded,
    required this.onToggle,
  });

  final SettingsSection section;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ExpandableWidget.custom(
      title: section.title,
      headerLeading: SvgImage(
        section.icon,
        width: twentyTwoPx,
        height: twentyTwoPx,
        color: themeColor.primaryColor,
      ),
      isExpanded: isExpanded,
      onHeaderTap: onToggle,
      content: _buildContent(context, themeColor),
      theme: ExpandableTheme(
        headerPadding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twentyTwoPx,
        ),
        contentPadding: EdgeInsets.zero,
        borderRadius: radius12,
        enableRipple: false,
        trailingIconColor: themeColor.primaryColor,
        collapsedBackgroundColor: themeColor.cardBgColor,
        expandedBackgroundColor: themeColor.cardBgColor,
        titleStyle: textTheme.titleMedium?.copyWith(
          fontSize: fifteenPx,
          fontWeight: FontWeight.w600,
        ),
        // Faster animation for snappy accordion behavior
        animationDuration: const Duration(milliseconds: 250),
        animationCurve: Curves.easeInOut,
      ),
    );
  }

  Widget _buildContent(BuildContext context, AppThemeColor themeColor) {
    return Container(
      padding: const EdgeInsets.only(
        left: sixteenPx,
        right: sixteenPx,
        top: twelvePx,
        bottom: twoPx,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < section.items.length; i++) ...[
            section.items[i],
            if (i < section.items.length - 1) gapH12,
          ],
          gapH16,
        ],
      ),
    );
  }
}
