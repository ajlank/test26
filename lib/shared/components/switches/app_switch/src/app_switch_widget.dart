import 'package:flutter/material.dart';

import 'app_switch_theme.dart';

class AppSwitch extends StatefulWidget {
  final bool initialValue;

  final ValueChanged<bool>? onChanged;

  final bool enabled;

  final Color? focusColor;

  final Color? hoverColor;

  final double? splashRadius;

  final AppSwitchTheme? switchTheme;

  const AppSwitch({
    super.key,
    this.initialValue = false,
    this.onChanged,
    this.enabled = true,
    this.focusColor,
    this.hoverColor,
    this.splashRadius,
    this.switchTheme,
  });

  @override
  AppSwitchState createState() => AppSwitchState();
}

class AppSwitchState extends State<AppSwitch> {
  void _handleChanged(bool? newValue) {
    if (newValue != null && widget.enabled) {
      // Don't update internal state - let the parent decide via callback
      // The parent will update its state and pass down new initialValue
      widget.onChanged?.call(newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Transform.scale(
      scaleY: widget.switchTheme?.scale ?? 0.93,
      scaleX: widget.switchTheme?.scale ?? 0.93,
      child: Switch(
        // Always use parent's value - fully controlled switch
        value: widget.initialValue,
        onChanged: widget.enabled ? _handleChanged : null,

        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return widget.switchTheme?.activeThumbColor ??
                theme.colorScheme.primary;
          }
          return widget.switchTheme?.inactiveThumbColor ??
              theme.colorScheme.onSurface;
        }),
        activeTrackColor:
            widget.switchTheme?.activeTrackColor ??
            theme.colorScheme.primary.withValues(alpha: 0.5),
        inactiveTrackColor:
            widget.switchTheme?.inactiveTrackColor ??
            theme.colorScheme.onSurface.withValues(alpha: 0.3),
        trackOutlineWidth: WidgetStateProperty.all(
          widget.switchTheme?.trackOutlineWidth ?? 0,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return widget.switchTheme?.trackOutlineColor ?? Colors.transparent;
        }),
        materialTapTargetSize:
            widget.switchTheme?.materialTapTargetSize ??
            MaterialTapTargetSize.shrinkWrap,
        focusColor: widget.focusColor,
        hoverColor: widget.hoverColor,
        splashRadius: widget.splashRadius,
      ),
    );
  }
}
