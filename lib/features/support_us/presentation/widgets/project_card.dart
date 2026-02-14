import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconImage;
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? subtitleColor;
  final Color? borderColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;

  const ProjectCard({
    super.key,
    required this.iconImage,
    required this.title,
    required this.subtitle,
    this.backgroundColor,
    this.titleColor,
    this.subtitleColor,
    this.borderColor,
    this.padding,
    this.borderRadius,
    this.boxShadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? EdgeInsets.all(twelvePx),
        decoration: BoxDecoration(
          color:
              backgroundColor ??
              Color.lerp(context.colors.backgroundColor, Colors.white, 0.5),
          borderRadius: borderRadius ?? BorderRadius.circular(sixteenPx),
          border: Border.all(color: context.colors.primaryColor10),
        ),
        child: Row(
          children: [
            SizedBox(
              width: fiftyFivePx,
              height: fiftyFivePx,
              child: Image.asset(iconImage),
            ),
            SizedBox(width: sixteenPx),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? AppColor.supportUsTextDark,
                      fontSize: sixteenPx,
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
      ),
    );
  }
}
