import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class InfoCard extends StatelessWidget {
  final String svgIcon;
  final String title;
  final String subtitle;
  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? titleColor;
  final Color? subtitleColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const InfoCard({
    super.key,
    required this.svgIcon,
    required this.title,
    required this.subtitle,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.titleColor,
    this.subtitleColor,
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
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: sixteenPx,
                    color: titleColor ?? AppColor.supportUsTextDark,
                  ),
                ),
                SizedBox(height: twoPx),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: fourteenPx,
                    color: subtitleColor ?? AppColor.supportUsTextLight,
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
