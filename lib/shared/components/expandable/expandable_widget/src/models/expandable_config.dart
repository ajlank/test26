import 'package:flutter/material.dart';
import '../enums/content_type.dart';

class ExpandableConfig {
  final String title;
  final String? subtitle;
  final int? itemCount;
  final bool isExpanded;
  final bool isLoading;
  final ContentType contentType;
  final VoidCallback? onHeaderTap;
  final Widget? headerLeading;
  final Widget? headerTrailing;
  final Widget? customContent;
  final List<Widget>? listItems;
  final Widget? emptyWidget;
  final Widget? loadingWidget;
  final bool enabled;
  final String? emptyMessage;

  const ExpandableConfig({
    required this.title,
    this.subtitle,
    this.itemCount,
    this.isExpanded = false,
    this.isLoading = false,
    this.contentType = ContentType.list,
    this.onHeaderTap,
    this.headerLeading,
    this.headerTrailing,
    this.customContent,
    this.listItems,
    this.emptyWidget,
    this.loadingWidget,
    this.enabled = true,
    this.emptyMessage,
  });

  ExpandableConfig copyWith({
    String? title,
    String? subtitle,
    int? itemCount,
    bool? isExpanded,
    bool? isLoading,
    ContentType? contentType,
    VoidCallback? onHeaderTap,
    Widget? headerLeading,
    Widget? headerTrailing,
    Widget? customContent,
    List<Widget>? listItems,
    Widget? emptyWidget,
    Widget? loadingWidget,
    bool? enabled,
    String? emptyMessage,
  }) {
    return ExpandableConfig(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      itemCount: itemCount ?? this.itemCount,
      isExpanded: isExpanded ?? this.isExpanded,
      isLoading: isLoading ?? this.isLoading,
      contentType: contentType ?? this.contentType,
      onHeaderTap: onHeaderTap ?? this.onHeaderTap,
      headerLeading: headerLeading ?? this.headerLeading,
      headerTrailing: headerTrailing ?? this.headerTrailing,
      customContent: customContent ?? this.customContent,
      listItems: listItems ?? this.listItems,
      emptyWidget: emptyWidget ?? this.emptyWidget,
      loadingWidget: loadingWidget ?? this.loadingWidget,
      enabled: enabled ?? this.enabled,
      emptyMessage: emptyMessage ?? this.emptyMessage,
    );
  }
}
