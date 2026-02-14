import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Custom styled slider for settings with label and value display
/// Adapted from dua-flutter-v4 SettingsSliderItem
class CustomSettingsSlider extends StatelessWidget {
  const CustomSettingsSlider({
    super.key,
    required this.label,
    this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.enabled = true,
    this.valueUnit,
    this.valueFormatter,
    this.padding,
  });

  /// Label text for the slider
  final String label;

  /// Optional subtitle text below the label
  final String? subtitle;

  /// Current slider value
  final double value;

  /// Minimum value
  final double min;

  /// Maximum value
  final double max;

  /// Callback when slider value changes
  final ValueChanged<double>? onChanged;

  /// Whether the slider is enabled
  final bool enabled;

  /// Optional value unit (e.g., "px", "%")
  final String? valueUnit;

  /// Optional custom value formatter
  final String Function(double)? valueFormatter;

  /// Optional padding
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      padding: padding ?? padding16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label section (without value)
          if (subtitle != null) ...[
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            gapH4,
            Text(
              subtitle!,
              style: textTheme.bodySmall?.copyWith(
                color: themeColor.textSecondaryColor,
              ),
            ),
            gapH12,
          ] else ...[
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            gapH12,
          ],
          // Slider with value display next to it
          Row(
            children: [
              Expanded(
                child: _SliderWidget(
                  min: min,
                  max: max,
                  value: value,
                  onChanged: enabled ? onChanged : null,
                  themeColor: themeColor,
                ),
              ),
              _ValueDisplay(
                value: value,
                valueUnit: valueUnit,
                valueFormatter: valueFormatter,
                themeColor: themeColor,
                textTheme: textTheme,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ValueDisplay extends StatelessWidget {
  const _ValueDisplay({
    required this.value,
    this.valueUnit,
    this.valueFormatter,
    required this.themeColor,
    required this.textTheme,
  });

  final double value;
  final String? valueUnit;
  final String Function(double)? valueFormatter;
  final AppThemeColor themeColor;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    String displayValue;

    if (valueFormatter != null) {
      displayValue = valueFormatter!(value);
    } else {
      displayValue = value.round().toLocalizedString(context);
      if (valueUnit != null) {
        displayValue += ' $valueUnit';
      }
    }

    return Padding(
      padding: const EdgeInsets.only(left: fourPx),
      child: Text(
        displayValue,
        style: textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: themeColor.primaryColor,
        ),
      ),
    );
  }
}

class _SliderWidget extends StatelessWidget {
  const _SliderWidget({
    required this.min,
    required this.max,
    required this.value,
    required this.onChanged,
    required this.themeColor,
  });

  final double min;
  final double max;
  final double value;
  final ValueChanged<double>? onChanged;
  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: fivePx,
        trackShape: const _FullWidthTrackShape(),
        activeTrackColor: themeColor.primaryColor,
        inactiveTrackColor: themeColor.primaryColor.withValues(alpha: 0.35),
        thumbColor: themeColor.primaryColor,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: eightPx),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: fifteenPx),
        tickMarkShape: SliderTickMarkShape.noTickMark,
        disabledActiveTrackColor: themeColor.primaryColor.withValues(
          alpha: 0.3,
        ),
        disabledInactiveTrackColor: themeColor.borderColor,
        disabledThumbColor: themeColor.grey300,
      ),
      child: Slider(
        value: value.clamp(min, max),
        min: min,
        max: max,
        onChanged: onChanged,
      ),
    );
  }
}

/// Custom track shape that extends to full width with minimal end padding
class _FullWidthTrackShape extends RoundedRectSliderTrackShape {
  const _FullWidthTrackShape();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? twoPx;
    final double trackLeft = offset.dx + fourPx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - eightPx;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
