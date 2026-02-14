import 'package:flutter/material.dart';

import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.buttonText,
    this.isFocused = true,
    this.height,
    required this.width,
    this.padding,
    required this.onTap,
    this.color,
    this.isError = false,
    required this.theme,
  });

  final String buttonText;
  final Color? color;
  final bool isFocused;
  final VoidCallback onTap;
  final double? height;
  final double width;
  final EdgeInsets? padding;
  final bool isError;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return OnTapWidget(
      borderRadius: fivePx,
      onTap: onTap,
      child: Container(
        width: width,
        height: height ?? fortyPx,
        decoration: const BoxDecoration(borderRadius: radius10),
        child: Center(
          child: Text(
            buttonText,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color:
                  color ??
                  (isError
                      ? theme.colorScheme.error
                      : isFocused
                      ? theme.primaryColor
                      : theme.textTheme.bodyMedium?.color),
            ),
          ),
        ),
      ),
    );
  }
}
