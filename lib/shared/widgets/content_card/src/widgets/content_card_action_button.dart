import 'package:flutter/material.dart';

class ContentCardActionButton extends StatelessWidget {
  const ContentCardActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      splashRadius: 24.0,
      constraints: const BoxConstraints(minWidth: 40.0, minHeight: 40.0),
      visualDensity: VisualDensity.compact,
    );
  }
}
