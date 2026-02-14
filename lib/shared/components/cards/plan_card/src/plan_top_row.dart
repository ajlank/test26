import 'package:flutter/material.dart';

class PlanTopRow extends StatelessWidget {
  const PlanTopRow({
    super.key,
    required this.planName,
    required this.onTapMoreButton,
    this.titleStyle,
    this.moreIconColor,
    this.moreIconSize,
    this.titleMaxLines = 2,
  });

  final String planName;
  final VoidCallback onTapMoreButton;
  final TextStyle? titleStyle;
  final Color? moreIconColor;
  final double? moreIconSize;
  final int titleMaxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            planName,
            maxLines: titleMaxLines,
            overflow: TextOverflow.ellipsis,
            style:
                titleStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
          ),
        ),

        IconButton(
          icon: Icon(
            Icons.more_horiz,
            size: moreIconSize ?? 20,
            color: moreIconColor ?? theme.colorScheme.onSurfaceVariant,
          ),
          onPressed: onTapMoreButton,
        ),
      ],
    );
  }
}
