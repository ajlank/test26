import 'package:flutter/material.dart';

class NumberedAvatar extends StatelessWidget {
  final String value;

  final double radius;

  final Color? backgroundColor;

  final Color? textColor;

  final TextStyle? textStyle;

  const NumberedAvatar({
    super.key,
    required this.value,
    this.radius = 20.0,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? theme.primaryColor,
      child: Text(
        value,
        style:
            textStyle ??
            theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 15.0,
              color: textColor ?? theme.colorScheme.onPrimary,
            ),
      ),
    );
  }
}
