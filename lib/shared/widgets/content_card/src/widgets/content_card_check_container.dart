import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:flutter/material.dart';
import '../models/content_card_widget_config.dart';
import '../models/content_card_theme.dart';
import 'check_icon_widget.dart';

class ContentCardCheckContainer extends StatelessWidget {
  final ContentCardWidgetConfig config;

  final ContentCardTheme theme;

  const ContentCardCheckContainer({
    super.key,
    required this.config,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    if (!config.showCheckContainer) {
      return const SizedBox.shrink();
    }

    final materialTheme = Theme.of(context);
    final containerColor =
        theme.checkContainerColor ?? context.colors.primaryColor10;
    final iconColor = theme.checkIconColor ?? materialTheme.primaryColor;
    final iconSize = theme.checkIconSize;

    Widget container = Container(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: CheckIconWidget(
        color: iconColor,
        size: iconSize,
        customIconPath: config.checkIcon,
      ),
    );

    if (config.checkContainerTappable &&
        config.onCheckContainerPressed != null) {
      return GestureDetector(
        onTap: config.onCheckContainerPressed,
        child: container,
      );
    }
    return container;
  }
}
