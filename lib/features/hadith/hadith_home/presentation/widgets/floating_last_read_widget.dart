import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class FloatingLastReadWidget extends StatelessWidget {
  const FloatingLastReadWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.trailingTextStyle,
    required this.onTap,
    required this.onDismiss,
  });

  final String title;
  final String subtitle;
  final String? trailing;
  final TextStyle? trailingTextStyle;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main content - wrapped with GestureDetector for navigation
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            decoration: BoxDecoration(
              color: themeColor.cardColor,
              border: Border(
                top: BorderSide(color: themeColor.primaryColor10, width: onePx),
              ),
              boxShadow: [
                BoxShadow(
                  color: themeColor.cardShadowColor,
                  blurRadius: twelvePx,
                  spreadRadius: twoPx,
                  offset: const Offset(0, -fourPx),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage(ImagePath.lastReadBgImg),
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: twelvePx,
                right: twelvePx,
                top: eighteenPx,
                bottom: eighteenPx,
              ),
              child: Row(
                children: [
                  // Icon
                  SizedBox(
                    width: fiftyPx,
                    height: fiftyPx,
                    child: Center(
                      child: SvgImage(SvgPath.iconBook, height: fortyPx),
                    ),
                  ),
                  gapW10,
                  // Title & Subtitle
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: themeColor.primaryColor,
                                fontSize: context.bodyMediumFontSize,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        gapH4,
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: themeColor.textPrimaryColor,
                                fontSize: context.bodyMediumFontSize,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                  // Trailing Arabic text
                  if (trailing != null) ...[
                    Text(
                      trailing!,
                      style:
                          trailingTextStyle ??
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontSize: context.headlineMediumFontSize,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    gapW8,
                  ],
                ],
              ),
            ),
          ),
        ),
        // Floating close button (positioned at top-right, above the widget)
        Positioned(
          top: -twentyTwoPx,
          right: twelvePx,
          child: InkWell(
            onTap: onDismiss,
            child: Container(
              width: fortyFivePx,
              height: fortyFivePx,
              alignment: Alignment.center,
              child: Container(
                width: twentyTwoPx,
                height: twentyTwoPx,
                decoration: BoxDecoration(
                  color: themeColor.grey600,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.close,
                  color: themeColor.buttonTextColor,
                  size: fourteenPx,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
