import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hajj_videos/presentation/presenter/hajj_videos_presenter.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/main_video_player.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/video_list_item.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class HajjVideoDetailsPage extends StatefulWidget {
  const HajjVideoDetailsPage({
    super.key,
    this.appBarTitle,
    this.subTitle,
    this.videoTitle,
    this.duration,
    this.isLive,
    this.videoUrl,
  });

  final String? appBarTitle;
  final String? subTitle;
  final String? videoTitle;
  final String? duration;
  final bool? isLive;
  final String? videoUrl;

  @override
  State<HajjVideoDetailsPage> createState() => _HajjVideoDetailsPageState();
}

class _HajjVideoDetailsPageState extends State<HajjVideoDetailsPage> {
  late HajjVideosPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = loadPresenter(HajjVideosPresenter());
  }

  @override
  void dispose() {
    unloadPresenterManually<HajjVideosPresenter>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        toolbarHeight: seventyPx,
        backgroundColor: context.colors.cardColor,
        leading: IconButton(
          icon: SvgPicture.asset(
            SvgPath.leftArrowSeconds,
            height: twentyPx, // Set the desired height
            width: twentyPx,
          ),
          onPressed: () => context.navigatorPop(),
        ),
        title: widget.appBarTitle ?? 'Hajj Videos',
        titleStyle: context.textTheme.bodyMedium!.copyWith(
          fontFamily: FontFamily.poppins,
          fontWeight: FontWeight.w700,
          fontSize: twentyPixels,
          letterSpacing: zeroPointThreePx,
          color: context.colors.appBarTitleColor,
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: paddingTop9,
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.namesOfAllahBodyBgColor,
            borderRadius: radiusTop22,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapH16, // Top margin for the first card
                MainVideoPlayer(
                  presenter: _presenter,
                  videoUrl: widget.videoUrl,
                ),
                Padding(
                  padding: padding16_21_16_9Point4,
                  child: Text(
                    widget.subTitle ?? '',
                    style: context.textTheme.titleSmall!.copyWith(
                      fontSize: sixteenPx,
                      fontWeight: FontWeight.w800,
                      color: context.colors.hajjVideosSubtitle,
                    ),
                  ),
                ),
                // List of other videos
                VideoListItem(
                  title: widget.videoTitle ?? '',
                  duration: widget.duration ?? '',
                  isLive: widget.isLive ?? false,
                ),
                gapH196, // Bottom padding for the list
              ],
            ),
          ),
        ),
      ),
    );
  }
}
