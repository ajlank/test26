import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class PromoBannerCard extends StatelessWidget {
  const PromoBannerCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIconPath,
    required this.trailingIconPath,
    this.onTap,
    this.backgroundColor,
    this.borderRadius,
    this.height,
    this.leadingIconSize,
    this.trailingIconSize,
    this.titleFontSize,
  });

  final String title;
  final String subtitle;
  final String leadingIconPath;
  final String trailingIconPath;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final double? height;
  final double? leadingIconSize;
  final double? trailingIconSize;
  final double? titleFontSize;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final effectiveHeight = height ?? 115.0;
    final effectiveBorderRadius = borderRadius ?? radius12;
    final effectiveLeadingIconSize = leadingIconSize ?? fortyPx;
    final effectiveTrailingIconSize = trailingIconSize ?? 80.0;

    return Container(
      height: effectiveHeight,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: effectiveBorderRadius,
        color: backgroundColor ?? themeColor.cardColor,
        image: const DecorationImage(
          image: AssetImage(ImagePath.lastReadBgImg),
          alignment: Alignment.bottomCenter,
          fit: BoxFit.fitWidth,
        ),
      ),
      child: Stack(
        children: [
          // Title at top left
          Positioned(
            top: sixteenPx,
            left: sixteenPx,
            right: sixteenPx,
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: context.titleLargeFontSize,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // Leading icon + subtitle row
          Positioned(
            bottom: sixteenPx,
            left: sixteenPx,
            right: effectiveTrailingIconSize + tenPx,
            child: Row(
              children: [
                SvgImage(
                  leadingIconPath,
                  height: effectiveLeadingIconSize,
                  width: effectiveLeadingIconSize,
                ),
                gapW10,
                Expanded(
                  child: Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: themeColor.subTitleColor,
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Trailing icon at bottom right corner
          Positioned(
            bottom: 0,
            right: 0,
            child: SvgImage(
              trailingIconPath,
              height: effectiveTrailingIconSize,
              width: effectiveTrailingIconSize,
            ),
          ),
        ],
      ),
    );
  }
}
