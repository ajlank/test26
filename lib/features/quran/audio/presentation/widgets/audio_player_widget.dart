import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/widgets/nav_button_widget.dart';
import 'package:one_ummah/features/quran/audio/presentation/widgets/track_progress_bar.dart';
import 'package:one_ummah/shared/components/loading/capped_progress_indicator.dart';

/// Audio player widget displayed at the bottom of the screen.
///
/// This widget matches the Quran Majeed player design with SVG icons.
class AudioPlayerWidget extends StatelessWidget {
  const AudioPlayerWidget({super.key, required this.audioPresenter});

  final AudioPresenter audioPresenter;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return PresentableWidgetBuilder<AudioPresenter>(
      presenter: audioPresenter,
      builder: () {
        final audioState = audioPresenter.currentUiState;

        // Hide player if not showing
        if (!audioState.showAudioPlayer) {
          return const SizedBox.shrink();
        }

        final double progress = audioState.progress;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(color: context.colors.cardBgColor),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (audioState.isLoading)
                  LinearCappedProgressIndicator(
                    backgroundColor: context.colors.primaryColor.withAlphaInt(
                      20,
                    ),
                    color: context.colors.textSecondaryColor.withAlphaInt(10),
                    cornerRadius: 0,
                    minHeight: eightPx,
                  ),
                if (!audioState.isLoading)
                  TrackProgressBar(
                    key: const Key('audio_player_widget_track_progress_bar'),
                    isFromAudioPlayer: true,
                    progress: progress,
                    isFromDownloadState: false,
                    onTapSeek: (double seekPercent) async {
                      await audioPresenter.seekToPercent(seekPercent);
                    },
                    theme: theme,
                  ),
                // Match QuranDetailsBottomNavBar vertical padding (tenPx top & bottom)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: twentyPx,
                    vertical: tenPx,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      NavButtonWidget(
                        key: const Key(
                          'audio_player_widget_nav_button_widget_stop_audio',
                        ),
                        onTap: () async {
                          await audioPresenter.stopAudio();
                        },
                        iconSvgPath: SvgPath.icStopAudio,
                      ),
                      NavButtonWidget(
                        key: const Key(
                          'audio_player_widget_nav_button_widget_seek_to_previous_ayah',
                        ),
                        onTap: () async {
                          await audioPresenter.seekToPreviousAyah();
                        },
                        iconSvgPath: SvgPath.icPrevious,
                      ),
                      audioState.isPlaying
                          ? NavButtonWidget(
                              key: const Key(
                                'audio_player_widget_nav_button_widget_pause_audio',
                              ),
                              onTap: () async {
                                await audioPresenter.pauseAudio();
                              },
                              iconSvgPath: SvgPath.icPause,
                            )
                          : NavButtonWidget(
                              key: const Key(
                                'audio_player_widget_nav_button_widget_resume_playback',
                              ),
                              onTap: () async {
                                await audioPresenter.resumeAudio();
                              },
                              iconSvgPath: SvgPath.icPlayOutline,
                            ),
                      NavButtonWidget(
                        key: const Key(
                          'audio_player_widget_nav_button_widget_seek_to_next_ayah',
                        ),
                        onTap: () async {
                          await audioPresenter.seekToNextAyah();
                        },
                        iconSvgPath: SvgPath.icNextOutline,
                      ),
                      NavButtonWidget(
                        key: const Key(
                          'audio_player_widget_nav_button_widget_close_audio_player',
                        ),
                        onTap: () async {
                          await audioPresenter.stopAudio();
                        },
                        iconSvgPath: SvgPath.icX,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
