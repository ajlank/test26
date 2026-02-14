import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';

/// Banner card widget displaying challenges information
/// Green gradient card with title, badge count, and navigation arrow
class ChallengesBannerCard extends StatelessWidget {
  final int activeChallengesCount;
  final VoidCallback? onTap;

  const ChallengesBannerCard({
    super.key,
    this.activeChallengesCount = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: twelvePx),
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: fourteenPx,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              AppColor.primaryColorLight100,
              AppColor.primaryColorLight70,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: radius12,
          boxShadow: [
            BoxShadow(
              color: AppColor.primaryColorLight100.withValues(alpha: 0.3),
              blurRadius: eightPx,
              offset: const Offset(0, fourPx),
            ),
          ],
        ),
        child: Row(
          children: [
            // Challenges icon
            Container(
              width: fortyPx,
              height: fortyPx,
              decoration: BoxDecoration(
                color: AppColor.white.withValues(alpha: 0.2),
                borderRadius: radius8,
              ),
              child: const Icon(
                Icons.emoji_events_outlined,
                color: AppColor.white,
                size: twentyFourPx,
              ),
            ),
            gapW12,

            // Title and subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Challenges',
                        style: TextStyle(
                          color: AppColor.white,
                          fontSize: context.titleMediumFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (activeChallengesCount > 0) ...[
                        gapW8,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: twelvePx,
                            vertical: twoPx,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.white.withValues(alpha: 0.25),
                            borderRadius: radius12,
                          ),
                          child: Text(
                            activeChallengesCount.toString(),
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: context.labelSmallFontSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  gapH4,
                  Text(
                    activeChallengesCount > 0
                        ? '$activeChallengesCount active challenge${activeChallengesCount > 1 ? 's' : ''}'
                        : 'Join a challenge to stay motivated',
                    style: TextStyle(
                      color: AppColor.white.withValues(alpha: 0.85),
                      fontSize: context.bodySmallFontSize,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow icon
            Icon(
              Icons.chevron_right,
              color: AppColor.white.withValues(alpha: 0.85),
              size: twentyFourPx,
            ),
          ],
        ),
      ),
    );
  }
}
