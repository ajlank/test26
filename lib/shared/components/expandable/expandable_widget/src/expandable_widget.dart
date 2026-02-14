import 'package:flutter/material.dart';
import 'models/expandable_config.dart';
import 'models/expandable_theme.dart';
import 'widgets/header_section.dart';
import 'widgets/content_section.dart';
import 'enums/content_type.dart';

class ExpandableWidget extends StatelessWidget {
  final ExpandableConfig config;
  final ExpandableTheme? theme;

  const ExpandableWidget({super.key, required this.config, this.theme});

  factory ExpandableWidget.list({
    Key? key,
    required String title,
    String? subtitle,
    int? itemCount,
    required bool isExpanded,
    required VoidCallback onHeaderTap,
    required List<Widget> items,
    Widget? headerLeading,
    Widget? headerTrailing,
    Widget? emptyWidget,
    String? emptyMessage,
    ExpandableTheme? theme,
    bool enabled = true,
  }) {
    return ExpandableWidget(
      key: key,
      config: ExpandableConfig(
        title: title,
        subtitle: subtitle,
        itemCount: itemCount,
        isExpanded: isExpanded,
        onHeaderTap: onHeaderTap,
        headerLeading: headerLeading,
        headerTrailing: headerTrailing,
        listItems: items,
        emptyWidget: emptyWidget,
        emptyMessage: emptyMessage,
        enabled: enabled,
      ),
      theme: theme,
    );
  }

  factory ExpandableWidget.loading({
    Key? key,
    required String title,
    String? subtitle,
    required bool isExpanded,
    required VoidCallback onHeaderTap,
    Widget? headerLeading,
    Widget? headerTrailing,
    Widget? loadingWidget,
    ExpandableTheme? theme,
    bool enabled = true,
  }) {
    return ExpandableWidget(
      key: key,
      config: ExpandableConfig(
        title: title,
        subtitle: subtitle,
        isExpanded: isExpanded,
        isLoading: true,
        contentType: ContentType.loading,
        onHeaderTap: onHeaderTap,
        headerLeading: headerLeading,
        headerTrailing: headerTrailing,
        loadingWidget: loadingWidget,
        enabled: enabled,
      ),
      theme: theme,
    );
  }

  factory ExpandableWidget.custom({
    Key? key,
    required String title,
    String? subtitle,
    required bool isExpanded,
    required VoidCallback onHeaderTap,
    required Widget content,
    Widget? headerLeading,
    Widget? headerTrailing,
    ExpandableTheme? theme,
    bool enabled = true,
  }) {
    return ExpandableWidget(
      key: key,
      config: ExpandableConfig(
        title: title,
        subtitle: subtitle,
        isExpanded: isExpanded,
        contentType: ContentType.custom,
        onHeaderTap: onHeaderTap,
        headerLeading: headerLeading,
        headerTrailing: headerTrailing,
        customContent: content,
        enabled: enabled,
      ),
      theme: theme,
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveTheme = theme ?? const ExpandableTheme();
    final materialTheme = Theme.of(context);

    final backgroundColor = config.isExpanded
        ? effectiveTheme.expandedBackgroundColor
        : effectiveTheme.collapsedBackgroundColor;

    return AnimatedContainer(
      duration: effectiveTheme.animationDuration,
      curve: effectiveTheme.animationCurve,
      padding: effectiveTheme.containerPadding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: effectiveTheme.borderRadius,
      ),
      child: Column(
        children: [
          HeaderSection(
            config: config,
            theme: effectiveTheme,
            materialTheme: materialTheme,
          ),
          AnimatedContainer(
            duration: effectiveTheme.animationDuration,
            curve: effectiveTheme.animationCurve,
            height: config.isExpanded && effectiveTheme.dividerColor != null
                ? effectiveTheme.dividerHeight
                : 0,
            margin: config.isExpanded && effectiveTheme.dividerColor != null
                ? effectiveTheme.dividerMargin
                : EdgeInsets.zero,
            color: effectiveTheme.dividerColor,
          ),
          ContentSection(config: config, theme: effectiveTheme),
        ],
      ),
    );
  }
}
