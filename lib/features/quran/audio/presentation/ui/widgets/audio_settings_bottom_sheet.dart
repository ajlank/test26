import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/pages/reciter_page.dart';
import 'package:one_ummah/features/quran/audio/presentation/ui/widgets/counter_control_widget.dart';
import 'package:one_ummah/features/quran/audio/presentation/ui/widgets/row_with_dropdown_widget.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_ayah_modal.dart';
import 'package:one_ummah/shared/components/list_tiles/action_list_tile/action_list_tile.dart';
import 'package:one_ummah/shared/external_libs/custom_library/submit_button.dart';
import 'package:one_ummah/shared/external_libs/flexi_bottom_sheet/flexi_bottom_sheet.dart';

/// Bottom sheet for configuring audio playback settings.
///
/// Allows users to configure:
/// - Online/offline streaming
/// - Start and end surah/ayah selection
/// - Reciter selection
/// - Ayah repeat count
/// - Playback speed
class AudioSettingsBottomSheet extends StatelessWidget {
  const AudioSettingsBottomSheet({super.key});

  /// Shows the audio settings bottom sheet.
  static Future<void> show({
    required BuildContext context,
    required int currentSurahId,
    required int currentAyahId,
    required int totalAyahsInSurah,
  }) async {
    final AudioPresenter audioPresenter = locate<AudioPresenter>();

    // Initialize audio settings with current context
    audioPresenter.setStartSelection(currentSurahId, currentAyahId);
    audioPresenter.setEndSelection(currentSurahId, totalAyahsInSurah);

    final colors = context.colors;
    await FlexiBottomSheet.show(
      context: context,
      title: context.l10n.audioSettings,
      useDynamicHeight: true,
      maxHeight: MediaQuery.of(context).size.height * 0.75,
      backgroundColor: colors.cardColor,
      child: const AudioSettingsBottomSheet()._buildContent(context),
    );
  }

  static String _getSurahName(BuildContext context, int surahId) {
    final List<SurahEntity> surahs = locate<SurahRepository>().cachedSurahs;
    if (surahs.isEmpty || surahId < 1 || surahId > surahs.length) {
      return '${context.l10n.surah} $surahId';
    }
    final surah = surahs[surahId - 1];
    return context.isBengali ? surah.nameBn : surah.nameEn;
  }

  Widget _buildContent(BuildContext context) {
    final AudioPresenter audioPresenter = locate<AudioPresenter>();
    final colors = context.colors;

    return PresentableWidgetBuilder<AudioPresenter>(
      presenter: audioPresenter,
      builder: () {
        final uiState = audioPresenter.currentUiState;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Online Audio Stream Toggle
            ActionListTile.svgWithSwitch(
              title: context.l10n.onlineAudioStream,
              iconPath: SvgPath.icMusicPlaylist,
              switchValue: uiState.isOnlineStreaming,
              onSwitchChanged: (_) => audioPresenter.toggleOnlineStreaming(),
              theme: ActionListTileTheme(
                padding: paddingH12V12,
                iconSize: twentyOnePx,
                iconTextGap: sixteenPx,
                textStyle: context.textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colors.titleColor,
                  fontSize: context.labelSmallFontSize,
                ),
              ),
            ),

            // 2. Start Surah & Ayah Selection
            RowWithDropdownWidget(
              iconPath: SvgPath.icDocumentUpload,
              title: context.l10n.startSurah,
              subtitle:
                  '${_getSurahName(context, uiState.selectedStartSurahId)} ${uiState.selectedStartSurahId}:${uiState.selectedStartAyahId}',
              onTap: () => _showStartSelection(context, audioPresenter),
            ),

            // 3. End Surah & Ayah Selection
            RowWithDropdownWidget(
              iconPath: SvgPath.icDocumentDownload,
              title: context.l10n.endSurah,
              subtitle:
                  '${_getSurahName(context, uiState.selectedEndSurahId)} ${uiState.selectedEndSurahId}:${uiState.selectedEndAyahId}',
              onTap: () => _showEndSelection(context, audioPresenter),
            ),

            // 4. Reciter Selection
            RowWithDropdownWidget(
              iconPath: SvgPath.icAudioSquare,
              title: context.l10n.selectReciter,
              subtitle: uiState.selectedReciter.name,
              onTap: () => _navigateToReciterSelection(context),
            ),

            // 5. Ayah Repeat Counter
            CounterControlWidget(
              label: context.l10n.ayahRepeat,
              iconPath: SvgPath.icRepeat,
              value: uiState.ayahRepeatCount,
              unit: ' ${context.l10n.times}',
              onIncrement: () {
                if (uiState.ayahRepeatCount < 10) {
                  audioPresenter.setAyahRepeatCount(
                    uiState.ayahRepeatCount + 1,
                  );
                }
              },
              onDecrement: () {
                if (uiState.ayahRepeatCount > 0) {
                  audioPresenter.setAyahRepeatCount(
                    uiState.ayahRepeatCount - 1,
                  );
                }
              },
              canIncrement: uiState.ayahRepeatCount < 10,
              canDecrement: uiState.ayahRepeatCount > 0,
            ),

            // 6. Playback Speed Counter
            CounterControlWidget(
              label: context.l10n.playbackSpeed,
              iconPath: SvgPath.icClock2,
              value: uiState.playbackSpeed,
              unit: 'x',
              onIncrement: () {
                if (uiState.playbackSpeed < 2.0) {
                  audioPresenter.setPlaybackSpeed(uiState.playbackSpeed + 0.25);
                }
              },
              onDecrement: () {
                if (uiState.playbackSpeed > 0.25) {
                  audioPresenter.setPlaybackSpeed(uiState.playbackSpeed - 0.25);
                }
              },
              canIncrement: uiState.playbackSpeed < 2.0,
              canDecrement: uiState.playbackSpeed > 0.25,
            ),

            gapH16,

            // Play Audio Button
            Padding(
              padding: paddingH12,
              child: SubmitButton(
                title: context.l10n.playAudio,
                textColor: colors.cardBgColor,
                buttonColor: colors.primaryColor,
                buttonRadius: twelvePx,
                buttonHeight: fortyFourPx,
                onTap: () async {
                  // Capture the selected surah before closing
                  final surahId = uiState.selectedStartSurahId;

                  // Close bottom sheet first to prevent navigation issues
                  // The context here is from the parent page, so we must close
                  // the bottom sheet before any async operations that might
                  // affect the navigation stack
                  if (context.mounted) {
                    context.navigatorPop();
                  }

                  // Start audio playback after bottom sheet is closed
                  await audioPresenter.playSurahAudio(surahId);
                },
              ),
            ),

            gapH18,
          ],
        );
      },
    );
  }

  void _showStartSelection(
    BuildContext context,
    AudioPresenter presenter,
  ) async {
    await JumpToAyahModal.showForSelection(
      context: context,
      title: context.l10n.selectStart,
      initialSurahIndex: presenter.currentUiState.selectedStartSurahId - 1,
      initialAyahIndex: presenter.currentUiState.selectedStartAyahId - 1,
      onSelected: (int surahId, int ayahId) {
        presenter.setStartSelection(surahId, ayahId);
      },
    );
  }

  void _showEndSelection(BuildContext context, AudioPresenter presenter) async {
    await JumpToAyahModal.showForSelection(
      context: context,
      title: context.l10n.selectEnd,
      initialSurahIndex: presenter.currentUiState.selectedEndSurahId - 1,
      initialAyahIndex: presenter.currentUiState.selectedEndAyahId - 1,
      onSelected: (int surahId, int ayahId) {
        presenter.setEndSelection(surahId, ayahId);
      },
    );
  }

  void _navigateToReciterSelection(BuildContext context) {
    context.navigatorPushSlideUp(const ReciterPage());
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }
}
