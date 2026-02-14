import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/duration_tag.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/live_badge.dart';

/// Widget for each item in the "More Videos" list.
class VideoListItem extends StatelessWidget {
  final String title;
  final String duration;
  final bool isLive;

  const VideoListItem({
    super.key,
    required this.title,
    required this.duration,
    this.isLive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: paddingH12B12,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.cardColor,
          borderRadius: radius12,
        ),
        child: Row(
          children: [
            // Thumbnail with Live badge if applicable
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    width: oneHundredFortyPx,
                    height: oneHundredPx,
                    color: context.colors.hajjVideosPlaceholderBg,
                    child: const Icon(
                      Icons.theaters,
                      color: Colors.white54,
                      size: thirtyPx,
                    ),
                  ),
                ),
                if (isLive)
                  const Positioned(top: sixPx, left: sixPx, child: LiveBadge()),
              ],
            ),
            gapW12,
            // Video details (Title and Duration)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  gapH11Point5,
                  Text(
                    title,
                    style: context.textTheme.bodyMedium!.copyWith(
                      fontSize: fourteenPx,
                      fontWeight: FontWeight.w600,
                      color: context.colors.appBarTitleColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  gapH20Pixels,
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: DurationTag(duration: duration),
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
