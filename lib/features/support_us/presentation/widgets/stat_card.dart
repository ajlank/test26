import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class StatCardLarge extends StatelessWidget {
  final String svgIcon;
  final String value;
  final String label;
  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? valueColor;
  final Color? labelColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const StatCardLarge({
    super.key,
    required this.svgIcon,
    required this.value,
    required this.label,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.valueColor,
    this.labelColor,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.all(sixteenPx),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            Color.lerp(context.colors.backgroundColor, Colors.white, 0.5),
        borderRadius: borderRadius ?? BorderRadius.circular(sixteenPx),
        border: Border.all(color: context.colors.primaryColor10),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(twelvePx),
            decoration: BoxDecoration(
              color: iconBackgroundColor ?? context.colors.shadeColor,
              borderRadius: BorderRadius.circular(twelvePx),
            ),
            child: SvgPicture.asset(svgIcon),
          ),
          SizedBox(width: sixteenPx),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: twentyPx,
                    fontWeight: FontWeight.bold,
                    color: valueColor ?? AppColor.supportUsTextDark,
                  ),
                ),
                SizedBox(height: twoPx),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: fourteenPx,
                    color: labelColor ?? AppColor.supportUsTextLight,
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

class StatCardSmall extends StatelessWidget {
  final String value;
  final String label;
  final String svgIcon;
  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? valueColor;
  final Color? labelColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const StatCardSmall({
    super.key,
    required this.value,
    required this.label,
    required this.svgIcon,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.valueColor,
    this.labelColor,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            Color.lerp(context.colors.backgroundColor, Colors.white, 0.5),
        borderRadius: borderRadius ?? BorderRadius.circular(sixteenPx),
        border: Border.all(color: context.colors.primaryColor10),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconBackgroundColor ?? context.colors.shadeColor,
              borderRadius: BorderRadius.circular(eightPx),
            ),
            child: SvgPicture.asset(svgIcon),
          ),
          SizedBox(width: twelvePx),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: eighteenPx,
                    color: valueColor ?? AppColor.supportUsTextDark,
                  ),
                ),
                SizedBox(height: twoPx),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: twelvePx,
                    color: labelColor ?? AppColor.supportUsTextLight,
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
