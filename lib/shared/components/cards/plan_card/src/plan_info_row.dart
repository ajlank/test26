import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PlanInfoRow extends StatelessWidget {
  const PlanInfoRow({
    super.key,
    this.iconPath,
    this.icon,
    required this.text,
    this.iconColor,
    this.iconSize,
    this.textStyle,
    this.spacing,
    this.maxLines = 1,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.iconWidget,
    this.textWidget,
    this.textFlex = 1,
    this.wrapInExpanded = true,
  });

  final String? iconPath;
  final IconData? icon;
  final String text;
  final Color? iconColor;
  final double? iconSize;
  final TextStyle? textStyle;
  final double? spacing;
  final int maxLines;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final Widget? iconWidget;
  final Widget? textWidget;
  final int textFlex;
  final bool wrapInExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget iconWidgetFinal;

    if (iconWidget != null) {
      iconWidgetFinal = iconWidget!;
    } else if (iconPath != null) {
      iconWidgetFinal = SvgPicture.asset(
        iconPath!,
        width: iconSize ?? 18,
        height: iconSize ?? 18,
        colorFilter: ColorFilter.mode(
          iconColor ?? theme.colorScheme.onSurfaceVariant,
          BlendMode.srcIn,
        ),
      );
    } else if (icon != null) {
      iconWidgetFinal = Icon(
        icon!,
        size: iconSize ?? 16,
        color: iconColor ?? theme.colorScheme.onSurfaceVariant,
      );
    } else {
      iconWidgetFinal = Icon(
        Icons.info_outline,
        size: iconSize ?? 16,
        color: iconColor ?? theme.colorScheme.onSurfaceVariant,
      );
    }

    Widget textWidgetFinal =
        textWidget ??
        Text(
          text,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style:
              textStyle ??
              theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
                fontSize: 13,
              ),
        );

    if (wrapInExpanded) {
      textWidgetFinal = Expanded(flex: textFlex, child: textWidgetFinal);
    }

    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        iconWidgetFinal,
        SizedBox(width: spacing ?? 10),
        textWidgetFinal,
      ],
    );
  }
}
