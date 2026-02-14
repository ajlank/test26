import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hajj_videos/presentation/presenter/hajj_videos_presenter.dart';
import 'package:video_player/video_player.dart';

class VideoControllerBar extends StatelessWidget {
  const VideoControllerBar({super.key, required this.presenter});

  final HajjVideosPresenter presenter;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Access observable uiState to trigger rebuilds
      final bool isPlaying = presenter.uiState.value.isPlaying;
      final double currentPosition = presenter.uiState.value.currentPosition;
      final double duration = presenter.uiState.value.duration;

      // Access controller for buffered value (non-reactive)
      final VideoPlayerController? controller = presenter.videoController;
      final VideoPlayerValue? value = controller?.value;

      return _buildBar(
        context,
        isPlaying: isPlaying,
        currentPosition: currentPosition,
        duration: duration,
        value: value,
      );
    });
  }

  Widget _buildBar(
    BuildContext context, {
    required bool isPlaying,
    required double currentPosition,
    required double duration,
    VideoPlayerValue? value,
  }) {
    // If controller is present, use real values. Otherwise keep hardcoded design values.
    final double progressValue = duration > 0
        ? currentPosition / duration
        : zeroPointFiveFive;

    final double bufferedValue =
        value != null && value.duration.inMilliseconds > 0
        ? (value.buffered.isNotEmpty
              ? value.buffered.last.end.inMilliseconds /
                    value.duration.inMilliseconds
              : 0.0)
        : zeroPointSixFour;

    return Row(
      children: [
        // Play button
        GestureDetector(
          onTap: () {
            presenter.togglePlayPause();
          },
          child: Container(
            height: twentyEightPx,
            width: fortyFivePx,
            margin: paddingLeft2,
            decoration: BoxDecoration(
              color: context.colors.hajjVideosControllerBg.withValues(
                alpha: zeroPointSeven,
              ),
              borderRadius: radius6,
            ),
            child: Center(
              child: Icon(
                isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: eighteenPx,
              ),
            ),
          ),
        ),
        gapW4,

        // Progress bar + right icons
        Expanded(
          child: Container(
            height: thirtyPx,
            margin: paddingRight8,
            padding: paddingH12,
            decoration: BoxDecoration(
              color: context.colors.hajjVideosControllerBg.withValues(
                alpha: zeroPointSeven,
              ),
              borderRadius: radius6,
            ),
            child: Row(
              children: [
                // Progress bar with layered background
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // First background layer (semi-transparent white)
                      ClipRRect(
                        borderRadius: radius3,
                        child: SizedBox(
                          height: tenPointFivePx,
                          child: LinearProgressIndicator(
                            minHeight: tenPx,
                            value: bufferedValue,
                            backgroundColor: Colors.transparent,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white.withValues(alpha: zeroPointOneSeven),
                            ),
                          ),
                        ),
                      ),

                      // Foreground green progress
                      Container(
                        decoration: BoxDecoration(
                          border: BoxBorder.all(
                            color: Colors.white.withValues(
                              alpha: zeroPointThreePx,
                            ),
                            width: onePointSixPx,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: radius3,
                          child: LinearProgressIndicator(
                            minHeight: tenPointFivePx,
                            value: progressValue,
                            backgroundColor: Colors.transparent,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              context.colors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                gapW6,

                // Right icons
                Row(
                  children: [
                    Icon(
                      Icons.signal_cellular_alt,
                      color: Colors.white,
                      size: eighteenPx,
                    ),
                    gapW6,
                    Icon(Icons.settings, color: Colors.white, size: eighteenPx),
                    gapW6,
                    // Icon(Icons.fullscreen, color: Colors.white, size: 18),
                    SvgPicture.asset(
                      SvgPath.cropSvg,
                      width: fourteenPx,
                      height: fourteenPx,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
