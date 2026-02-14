import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/image_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class RecentActivityTile extends StatelessWidget {
  const RecentActivityTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconImg,
    this.trailing,
    this.trailingTextStyle,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String iconImg;
  final String? trailing;
  final TextStyle? trailingTextStyle;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: radius12,
      child: Container(
        height: seventyFivePx,
        decoration: BoxDecoration(
          borderRadius: radius12,
          color: themeColor.cardColor,
          image: const DecorationImage(
            image: AssetImage(ImagePath.lastReadBgImg),
            alignment: Alignment.bottomCenter,
            fit: BoxFit.fitWidth,
          ),
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(left: 11, right: 16),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: fiftyPx,
                      height: fiftyPx,
                      child: Center(child: SvgImage(iconImg, height: fortyPx)),
                    ),
                    gapW7,
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: themeColor.primaryColor,
                                  fontSize: fourteenPx,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          gapH4,
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: themeColor.textPrimaryColor,
                                  fontSize: sixteenPx,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              if (trailing != null)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      trailing!,
                      style:
                          trailingTextStyle ??
                          Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: themeColor.textPrimaryColor,
                            fontSize: twentyPx,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
