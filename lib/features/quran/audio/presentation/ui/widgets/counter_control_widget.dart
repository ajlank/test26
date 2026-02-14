import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// A widget for incrementing/decrementing a counter value.
///
/// Displays a label with icon on left and counter controls on right.
/// Matches Quran-Majeed design pattern.
class CounterControlWidget extends StatelessWidget {
  final String label;
  final String iconPath;
  final dynamic value;
  final String unit;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final bool canIncrement;
  final bool canDecrement;

  const CounterControlWidget({
    super.key,
    required this.label,
    required this.iconPath,
    required this.value,
    required this.unit,
    required this.onIncrement,
    required this.onDecrement,
    required this.canIncrement,
    required this.canDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor colors = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Padding(
      padding: paddingH12V12,
      child: Row(
        children: [
          // Left side: Icon + Label (like MenuListItem)
          Expanded(
            child: Row(
              children: [
                SvgImage(
                  iconPath,
                  width: twentyOnePx,
                  height: twentyOnePx,
                  color: colors.primaryColor,
                ),
                gapW16,
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colors.titleColor,
                      fontSize: context.titleMediumFontSize,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right side: Counter container
          Container(
            padding: EdgeInsets.symmetric(horizontal: tenPx, vertical: sixPx),
            width: MediaQuery.of(context).size.width * 0.42,
            height: MediaQuery.of(context).size.width * 0.08,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(twentySevenPx),
              color: colors.primaryColor.withValues(alpha: 0.15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Minus button
                InkWell(
                  onTap: canDecrement ? onDecrement : null,
                  child: SvgImage(
                    SvgPath.icMinusCircle,
                    width: twentyOnePx,
                    height: twentyOnePx,
                    color: canDecrement
                        ? colors.primaryColor
                        : colors.primaryColor.withValues(alpha: 0.5),
                  ),
                ),

                // Value display
                Text(
                  value is int
                      ? '$value$unit'
                      : '${(value as double).toStringAsFixed(2)}$unit',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                    color: colors.subTitleColor,
                    fontSize: context.titleMediumFontSize,
                  ),
                ),

                // Plus button
                InkWell(
                  onTap: canIncrement ? onIncrement : null,
                  child: SvgImage(
                    SvgPath.icAddCircle,
                    width: twentyOnePx,
                    height: twentyOnePx,
                    color: canIncrement
                        ? colors.primaryColor
                        : colors.primaryColor.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
