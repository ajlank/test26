import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hajj_videos/presentation/presenter/hajj_videos_presenter.dart';
import 'package:one_ummah/features/hajj_videos/presentation/widgets/video_controller_bar.dart';
import 'package:video_player/video_player.dart';

/// Widget for the main video player at the top of the screen.
class MainVideoPlayer extends StatefulWidget {
  const MainVideoPlayer({super.key, required this.presenter, this.videoUrl});

  final HajjVideosPresenter presenter;
  final String? videoUrl;

  @override
  State<MainVideoPlayer> createState() => _MainVideoPlayerState();
}

class _MainVideoPlayerState extends State<MainVideoPlayer> {
  @override
  void initState() {
    super.initState();
    // Initialize video through presenter
    widget.presenter.initializeVideo(videoUrl: widget.videoUrl);
  }

  @override
  Widget build(BuildContext context) {
    // Access controller outside Obx as it's not an observable
    final bool isInitialized = widget.presenter.isVideoInitialized;
    final VideoPlayerController? controller = widget.presenter.videoController;

    return Padding(
      padding: paddingH12,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video placeholder and controls
            Stack(
              children: [
                // Placeholder for the video thumbnail
                ClipRRect(
                  borderRadius: radiusTop12,
                  child: SizedBox(
                    height: twoHundredTenPx,
                    width: double.infinity,
                    child: isInitialized && controller != null
                        ? FittedBox(
                            fit: BoxFit.cover,
                            child: SizedBox(
                              width: controller.value.size.width,
                              height: controller.value.size.height,
                              child: AspectRatio(
                                aspectRatio: controller.value.aspectRatio,
                                child: VideoPlayer(controller),
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.theaters,
                            color: Colors.white54,
                            size: sixtyPx,
                          ),
                  ),
                ),
                // Gradient overlay for better control visibility
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: radiusTop12,
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: zeroPointSeven),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: tenPx,
                  left: eightPx,
                  right: eightPx,
                  child: VideoControllerBar(presenter: widget.presenter),
                ),
              ],
            ),
            // Video Title
            Padding(
              padding: paddingH12V11,
              child: Text(
                'Hajj-Muslim pilgrims face losing out from online booking to Mecca',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: fifteenPx,
                  letterSpacing: 0,
                  color: context.colors.appBarTitleColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
