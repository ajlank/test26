import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/widgets/audio_player_widget.dart';
import 'package:one_ummah/features/quran/audio/presentation/ui/widgets/audio_settings_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/advance_copy_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/auto_scroll_control_widget.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_details_body.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_details_bottom_nav_bar.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/pages/translation_selection_page.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_ayah_modal.dart';
import 'package:one_ummah/shared/components/settings_drawer/dynamic_settings_drawer.dart';
import 'package:one_ummah/shared/components/settings_items/settings_items.dart';
import 'package:one_ummah/shared/components/sliding_panel/sliding_panel_export.dart';
import 'package:one_ummah/shared/external_libs/fancy_scaffold/fancy_scaffold_export.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Quran Details Page
///
/// Displays ayahs from a specific Surah, Juz, Page, or Hizb in list view
/// with smooth scroll-based AppBar and BottomNavBar visibility animations
class QuranDetailsPage extends StatefulWidget {
  /// The selected surah (if navigating from Surah tab)
  final SurahEntity? surah;

  /// The selected juz (if navigating from Juz tab)
  final JuzEntity? juz;

  /// The selected page (if navigating from Page tab)
  final PageEntity? page;

  /// The selected hizb (if navigating from Hizb tab)
  final HizbEntity? hizb;

  /// Initial surah number to scroll to (used when clicking surah within Juz)
  final int? initialSurahNumber;

  /// Initial ayah number to scroll to (used for last read navigation)
  final int? initialAyahNumber;

  const QuranDetailsPage({
    super.key,
    this.surah,
    this.juz,
    this.page,
    this.hizb,
    this.initialSurahNumber,
    this.initialAyahNumber,
  }) : assert(
         surah != null || juz != null || page != null || hizb != null,
         'At least one parameter must be provided',
       );

  @override
  State<QuranDetailsPage> createState() => _QuranDetailsPageState();
}

class _QuranDetailsPageState extends State<QuranDetailsPage> {
  late final QuranDetailsPresenter _presenter;
  late final AudioPresenter _audioPresenter;
  StreamSubscription<int?>? _audioAyahSubscription;
  Timer? _audioScrollDebounceTimer;
  (int, int)? _lastScrolledAudioAyah;

  @override
  void initState() {
    super.initState();
    _presenter = QuranDetailsPresenter();
    _audioPresenter = locate<AudioPresenter>();

    // Initialize presenter with source entity
    _presenter.initialize(
      surah: widget.surah,
      juz: widget.juz,
      page: widget.page,
      hizb: widget.hizb,
      initialSurahNumber: widget.initialSurahNumber,
      initialAyahNumber: widget.initialAyahNumber,
    );

    _audioAyahSubscription = _audioPresenter.currentAyahStream.listen(
      _handleAudioAyahChanged,
    );
  }

  void _handleAudioAyahChanged(int? ayahNumber) {
    if (!mounted || ayahNumber == null) return;

    final audioState = _audioPresenter.currentUiState;
    final surahId = audioState.currentSurahId;
    if (surahId == null || !audioState.showAudioPlayer) return;

    final key = (surahId, ayahNumber);
    if (_lastScrolledAudioAyah == key) return;
    _lastScrolledAudioAyah = key;

    final detailsState = _presenter.currentUiState;
    if (detailsState.surah != null && detailsState.surah!.serial != surahId) {
      return;
    }

    _audioScrollDebounceTimer?.cancel();
    _audioScrollDebounceTimer = Timer(const Duration(milliseconds: 50), () {
      if (!mounted) return;
      _presenter.scrollToPlayingAyah(
        surahNumber: surahId,
        ayahNumber: ayahNumber,
      );
    });
  }

  /// Handles translation button tap from bottom nav bar
  /// Opens the translation selection page with slide-up animation
  void _onNavBarLanguageTap() async {
    await context.navigatorPushSlideUp(const TranslationSelectionPage());
    _presenter.refreshTranslations();
  }

  /// Handles auto-scroll button tap from bottom nav bar
  /// Toggles auto-scroll mode on/off
  void _onAutoScrollTap() {
    _presenter.toggleAutoScroll();
  }

  /// Handles play button tap from bottom nav bar
  /// Opens the audio settings bottom sheet
  void _onPlayTap() {
    final uiState = _presenter.currentUiState;

    // Get current surah info for audio playback
    int surahId;
    int totalAyahs;

    if (uiState.surah != null) {
      surahId = uiState.surah!.serial;
      totalAyahs = uiState.surah!.totalAyah;
    } else if (uiState.ayahs.isNotEmpty) {
      final firstAyah = uiState.ayahs.first;
      surahId = firstAyah.surahNumber;
      final surah = uiState.surahsMap[surahId];
      totalAyahs = surah?.totalAyah ?? uiState.ayahs.length;
    } else {
      return;
    }

    AudioSettingsBottomSheet.show(
      context: context,
      currentSurahId: surahId,
      currentAyahId: 1,
      totalAyahsInSurah: totalAyahs,
    );
  }

  /// Shows the Jump to Ayah modal dialog
  /// Reuses the same modal from the Quran Home page
  void _showJumpBottomSheet(BuildContext context) {
    final contextColor = context.colors;
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: contextColor.dialogBarrierColor,
      builder: (BuildContext dialogContext) {
        return const JumpToAyahModal();
      },
    );
  }

  /// Handles copy button tap from bottom nav bar
  /// Opens the advanced copy bottom sheet for copying multiple ayahs
  void _onCopyTap() {
    final uiState = _presenter.currentUiState;

    // Get current surah info based on display mode
    int surahId;
    String surahName;
    int totalAyahs;

    if (uiState.surah != null) {
      // Surah mode - use the current surah
      surahId = uiState.surah!.serial;
      surahName = context.isBengali
          ? uiState.surah!.nameBn
          : uiState.surah!.nameEn;
      totalAyahs = uiState.surah!.totalAyah;
    } else if (uiState.ayahs.isNotEmpty) {
      // Juz/Page/Hizb mode - use the first ayah's surah info
      final firstAyah = uiState.ayahs.first;
      surahId = firstAyah.surahNumber;
      final surah = uiState.surahsMap[surahId];
      surahName = context.isBengali
          ? (surah?.nameBn ?? 'সূরা $surahId')
          : (surah?.nameEn ?? 'Surah $surahId');
      totalAyahs = uiState.ayahs.where((a) => a.surahNumber == surahId).length;
    } else {
      // Fallback - should not happen
      return;
    }

    AdvanceCopyBottomSheet.show(
      context: context,
      surahId: surahId,
      surahName: surahName,
      totalAyahs: totalAyahs,
    );
  }

  /// Builds the bottom navigation bar based on current state
  Widget _buildBottomNavBar(QuranDetailsUiState uiState) {
    final bool showAutoScroll = uiState.isAutoScrollActive;

    if (showAutoScroll) {
      return AutoScrollControlWidget(
        onStopTap: _presenter.stopAutoScroll,
        onPlayPauseTap: uiState.isAutoScrolling
            ? _presenter.pauseAutoScroll
            : _presenter.resumeAutoScroll,
        onPreviousTap: _presenter.scrollUpBy100Pixels,
        onSpeedIncrease: () => _presenter.changeAutoScrollSpeed(0.5),
        onSpeedDecrease: () => _presenter.changeAutoScrollSpeed(-0.5),
        isScrolling: uiState.isAutoScrolling,
        speed: uiState.autoScrollSpeed,
      );
    }
    // Show audio player if audio is playing
    if (_audioPresenter.currentUiState.showAudioPlayer) {
      return AudioPlayerWidget(audioPresenter: _audioPresenter);
    }

    return QuranDetailsBottomNavBar(
      onLanguageTap: _onNavBarLanguageTap,
      onBookTap: null,
      onPlayTap: _onPlayTap,
      onAutoScrollTap: _onAutoScrollTap,
      onPasteTap: _onCopyTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<QuranDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final QuranDetailsUiState uiState = _presenter.currentUiState;
        final bool showAutoScroll = uiState.isAutoScrollActive;

        return PresentableWidgetBuilder<AudioPresenter>(
          presenter: _audioPresenter,
          builder: () {
            final audioState = _audioPresenter.currentUiState;
            final bool showAudioPlayer = audioState.showAudioPlayer;
            final bool forceVisible = showAutoScroll || showAudioPlayer;

            return FancyScaffold(
              body: BodyWithSlidingPanel(
                isOpen: uiState.isSettingsOpen,
                onClose: _presenter.toggleSettings,
                body: QuranDetailsBody(presenter: _presenter, uiState: uiState),
                panel: DynamicSettingsDrawer(
                  sections: [
                    SettingsSection(
                      title: context.l10n.viewSettings,
                      icon: SvgPath.icViews,
                      items: const [
                        ShowArabicItem(),
                        ShowTranslationItem(),
                        TajweedItem(),
                        WordByWordItem(),
                      ],
                    ),
                    SettingsSection(
                      title: context.l10n.fontSettings,
                      icon: SvgPath.icFont,
                      items: const [
                        ArabicFontSizeItem(),
                        TranslationFontSizeItem(),
                        ArabicFontItem(),
                      ],
                    ),
                  ],
                ),
              ),
              appBar: CustomAppBar(
                title: uiState.getTitle(context),
                includeStatusBarPadding: false,
                dropDownPath: Icons.keyboard_arrow_down,
                dropDownIconSize: twentyFourPx,
                onTap: () => _showJumpBottomSheet(context),
                actions: [
                  IconButton(
                    icon: SvgImage(
                      SvgPath.icSettingsDeactive,
                      color: context.colors.appBarTitleColor,
                    ),
                    tooltip: context.l10n.settings,
                    onPressed: _presenter.toggleSettings,
                  ),
                ],
              ),
              bottomNavigationBar: _buildBottomNavBar(uiState),
              bottomNavigationBarHeight: sixtyPx,
              forceVisible: forceVisible,
              floatingWidgetController: _presenter.floatingWidgetController,
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _audioAyahSubscription?.cancel();
    _audioScrollDebounceTimer?.cancel();
    super.dispose();
  }
}
