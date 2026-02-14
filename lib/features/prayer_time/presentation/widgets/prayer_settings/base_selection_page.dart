import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

import 'selection_card.dart';
import 'selection_option.dart';

/// A reusable base page for selection list screens.
/// Shows a list of options where only one can be selected.
class BaseSelectionPage<T> extends StatelessWidget {
  const BaseSelectionPage({
    super.key,
    required this.title,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    this.headerWidget,
    this.showInfoButton = false,
    this.onInfoTap,
  });

  final String title;
  final List<SelectionOption<T>> options;
  final T selectedId;
  final ValueChanged<T> onSelect;
  final Widget? headerWidget;
  final bool showInfoButton;
  final VoidCallback? onInfoTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      appBar: CustomAppBar(
        title: title,
        actions: showInfoButton
            ? [
                IconButton(
                  onPressed: onInfoTap,
                  icon: Icon(
                    Icons.info_outline_rounded,
                    color: themeColor.titleColor,
                  ),
                ),
              ]
            : null,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
        children: [
          if (headerWidget != null) ...[headerWidget!, gapH16],
          ...options.map(
            (option) => SelectionCard<T>(
              option: option,
              isSelected: option.id == selectedId,
              onTap: () => onSelect(option.id),
            ),
          ),
        ],
      ),
    );
  }
}
