import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hajj_videos/presentation/pages/hajj_videos_details.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/video_card.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

/// Hajj Videos Page displaying a grid of video cards.
///
/// This page shows hajj-related videos in a 2-column grid layout
/// with live indicators and duration badges.
class HajjVideosPage extends StatelessWidget {
  const HajjVideosPage({
    super.key,
    this.topTitle,
    this.videoTitle,
    this.liveTitle,
    this.timerTitle,
  });

  final String? topTitle;
  final String? videoTitle;
  final String? liveTitle;
  final String? timerTitle;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor contextColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: topTitle ?? 'Hajj Videos',
        toolbarHeight: eightyPx,
        centerTitle: true,
        leading: IconButton(
          icon: SvgPicture.asset(
            SvgPath.leftArrowSeconds,
            height: twentyPx,
            width: twentyPx,
          ),
          onPressed: () => context.navigatorPop(),
        ),
        titleStyle: textTheme.bodyMedium!.copyWith(
          fontFamily: FontFamily.poppins,
          fontWeight: FontWeight.w700,
          fontSize: twentyOnePointThreePx,
          letterSpacing: zeroPointTwoPx,
          color: contextColor.appBarTitleColor,
        ),
      ),
      body: GestureDetector(
        onTap: () => context.navigatorPush(
          HajjVideoDetailsPage(
            appBarTitle: 'Hajj Videos',
            subTitle: 'Live',
            videoTitle:
                'Card widget that displays a video thumbnail and its title underneath.',
            duration: '52:25:00',
            isLive: true,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: sixteenPx),
          child: GridView.builder(
            itemCount: 6,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (BuildContext context, int index) {
              return VideoCard(
                contextColor: contextColor,
                liveTitle: liveTitle,
                videoTitle: videoTitle,
                timerTitle: timerTitle,
              );
            },
          ),
        ),
      ),
    );
  }
}
