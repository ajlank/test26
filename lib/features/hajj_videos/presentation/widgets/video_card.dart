import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class VideoCard extends StatelessWidget {
  const VideoCard({
    super.key,
    this.videoTitle,
    this.videoPath,
    this.liveTitle,
    this.timerTitle,
    this.contextColor,
  });

  final String? videoTitle;
  final String? videoPath;
  final String? liveTitle;
  final String? timerTitle;
  final AppThemeColor? contextColor;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = contextColor ?? context.colors;
    final TextTheme textTheme = context.textTheme;

    return Container(
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(tenPx),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VideoThumbnail(
            themeColor: themeColor,
            textTheme: textTheme,
            liveTitle: liveTitle,
            timerTitle: timerTitle,
          ),
          _VideoTitle(
            themeColor: themeColor,
            textTheme: textTheme,
            videoTitle: videoTitle,
          ),
        ],
      ),
    );
  }
}

class VideoThumbnail extends StatelessWidget {
  const VideoThumbnail({
    super.key,
    required this.themeColor,
    required this.textTheme,
    this.liveTitle,
    this.timerTitle,
  });

  final AppThemeColor themeColor;
  final TextTheme textTheme;
  final String? liveTitle;
  final String? timerTitle;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radiusLR13,
      child: Container(
        color: themeColor.videoCardColor,
        padding: paddingV2,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _LiveBadge(
              themeColor: themeColor,
              textTheme: textTheme,
              liveTitle: liveTitle,
            ),
            Icon(
              Icons.video_library_rounded,
              size: fortyPx,
              color: themeColor.cardBgColor,
            ),
            _TimerBadge(
              themeColor: themeColor,
              textTheme: textTheme,
              timerTitle: timerTitle,
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge({
    required this.themeColor,
    required this.textTheme,
    this.liveTitle,
  });

  final AppThemeColor themeColor;
  final TextTheme textTheme;
  final String? liveTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding1186,
      child: Row(
        children: [
          Container(
            padding: paddingH6V2,
            width: fortyFivePx,
            decoration: BoxDecoration(
              color: themeColor.liveTitle,
              borderRadius: BorderRadius.circular(tenPx),
            ),
            child: Row(
              children: [
                Container(
                  height: sevenPx,
                  width: sevenPx,
                  decoration: BoxDecoration(
                    color: themeColor.cardBgColor,
                    borderRadius: BorderRadius.circular(twelvePx),
                  ),
                ),
                gapW4,
                Text(
                  liveTitle ?? '',
                  style: textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: elevenPx,
                    color: themeColor.cardBgColor,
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

class _TimerBadge extends StatelessWidget {
  const _TimerBadge({
    required this.themeColor,
    required this.textTheme,
    this.timerTitle,
  });

  final AppThemeColor themeColor;
  final TextTheme textTheme;
  final String? timerTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: paddingOnly119,
      child: Row(
        children: [
          Container(
            padding: padding515,
            decoration: BoxDecoration(
              color: themeColor.timerBg,
              borderRadius: BorderRadius.circular(fourPx),
            ),
            child: Text(
              timerTitle ?? '',
              style: textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: elevenPx,
                color: themeColor.cardBgColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoTitle extends StatelessWidget {
  const _VideoTitle({
    required this.themeColor,
    required this.textTheme,
    this.videoTitle,
  });

  final AppThemeColor themeColor;
  final TextTheme textTheme;
  final String? videoTitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: padding9512,
        child: Text(
          videoTitle ?? '',
          maxLines: 2,
          style: textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w500,
            overflow: TextOverflow.ellipsis,
            fontSize: 13,
            height: onePointThree,
            color: themeColor.namesOfAllahIconColor,
          ),
        ),
      ),
    );
  }
}
