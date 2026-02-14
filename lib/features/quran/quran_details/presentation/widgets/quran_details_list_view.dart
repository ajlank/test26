import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/core/utils/share_helper.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/page_number_widget.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/pin_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_options_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/word_by_word_ayah_widget.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/word_info_bottom_sheet.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/tafsir_details_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/cards/surah_header_card/surah_header_card.dart';
import 'package:one_ummah/shared/external_libs/quran_positioned_scroll_bar.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

class QuranDetailsListView extends StatefulWidget {
  final QuranDetailsPresenter presenter;
  final QuranDetailsUiState uiState;
  final double bottomPadding;
  final bool isCurrentPage;

  const QuranDetailsListView({
    super.key,
    required this.presenter,
    required this.uiState,
    required this.bottomPadding,
    this.isCurrentPage = true,
  });

  @override
  State<QuranDetailsListView> createState() => _QuranDetailsListViewState();
}

class _QuranDetailsListViewState extends State<QuranDetailsListView> {
  late final SettingsPresenter _settingsPresenter;
  late final AudioPresenter _audioPresenter;
  bool _requestedWordByWordLoad = false;
  String? _lastWordByWordLanguage;

  @override
  void initState() {
    super.initState();
    _settingsPresenter = locate<SettingsPresenter>();
    _audioPresenter = locate<AudioPresenter>();
  }

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<SettingsPresenter>(
      presenter: _settingsPresenter,
      builder: () {
        final showWordByWord = _settingsPresenter.currentUiState.showWordByWord;
        final showTajweed = _settingsPresenter.currentUiState.showTajweed;
        final showTransliteration =
            _settingsPresenter.currentUiState.showTransliteration;
        final selectedFont =
            _settingsPresenter.currentUiState.selectedArabicFont;
        final arabicFontFamily = selectedFont.fontFamily;
        final showArabic = _settingsPresenter.currentUiState.showArabic;
        final showTranslation =
            _settingsPresenter.currentUiState.showTranslation;
        final arabicFontSize = _settingsPresenter.currentUiState.arabicFontSize;
        final translationFontSize =
            _settingsPresenter.currentUiState.translationFontSize;

        final wordByWordLanguage =
            _settingsPresenter.currentUiState.wordByWordLanguage;

        // Detect language change to force reload word-by-word data
        final bool languageChanged =
            _lastWordByWordLanguage != null &&
            _lastWordByWordLanguage != wordByWordLanguage;
        _lastWordByWordLanguage = wordByWordLanguage;

        final bool shouldLoadWordByWordData =
            widget.isCurrentPage && (showWordByWord || showTajweed);
        if (!shouldLoadWordByWordData) {
          _requestedWordByWordLoad = false;
        } else if (languageChanged ||
            (!_requestedWordByWordLoad &&
                widget.uiState.ayahs.any((a) => a.wordByWordData.isEmpty))) {
          _requestedWordByWordLoad = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            widget.presenter.refreshWordByWordForCurrentPage(
              language: wordByWordLanguage,
            );
          });
        }

        return PresentableWidgetBuilder<AudioPresenter>(
          presenter: _audioPresenter,
          builder: () {
            final audioState = _audioPresenter.currentUiState;
            final isAudioActive =
                audioState.showAudioPlayer &&
                audioState.currentSurahId != null &&
                audioState.currentAyahIndex != null;

            // Only attach scroll controllers to the current page to avoid
            // "ScrollController attached to multiple scroll views" error
            final listView = ScrollablePositionedList.builder(
              itemScrollController: widget.isCurrentPage
                  ? widget.presenter.itemScrollController
                  : null,
              itemPositionsListener: widget.isCurrentPage
                  ? widget.presenter.itemPositionsListener
                  : null,
              initialScrollIndex: widget.isCurrentPage
                  ? (widget.uiState.initialScrollIndex ?? 0)
                  : 0,
              itemCount: widget.uiState.ayahs.length,
              padding: EdgeInsets.only(
                top: tenPx,
                left: tenPx,
                right: tenPx,
                bottom: widget.bottomPadding,
              ),
              physics: const ClampingScrollPhysics(),
              addRepaintBoundaries: true,
              addAutomaticKeepAlives: false,
              minCacheExtent: 600,
              itemBuilder: (context, index) {
                final ayah = widget.uiState.ayahs[index];
                final bool isLast = index == widget.uiState.ayahs.length - 1;

                final bool showSurahHeader = widget.uiState.surah != null
                    ? index == 0
                    : index == 0 ||
                          widget.uiState.ayahs[index - 1].surahNumber !=
                              ayah.surahNumber;

                final surahForHeader =
                    widget.uiState.surah ??
                    widget.uiState.surahsMap[ayah.surahNumber];

                final bool showBismillah = widget.uiState.surah != null
                    ? index == 0 &&
                          surahForHeader != null &&
                          surahForHeader.serial != 1 &&
                          surahForHeader.serial != 9
                    : index == 0 &&
                          ayah.surahNumber != 1 &&
                          ayah.surahNumber != 9;

                final bool isPlayingAyah =
                    isAudioActive &&
                    ayah.surahNumber == audioState.currentSurahId &&
                    ayah.ayahNumber == audioState.currentAyahIndex;

                return Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : tenPx),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showSurahHeader && surahForHeader != null) ...[
                        SurahHeaderCard(
                          key: ValueKey(
                            'surah_header_${surahForHeader.serial}_$index',
                          ),
                          suraNumber: '${surahForHeader.serial}',
                          suraName: QuranUtils.getTranslatedSurahName(
                            surahNumber: surahForHeader.serial,
                            context: context,
                          ),
                          nameTranslation: QuranUtils.getMeaningOfSurah(
                            surah: surahForHeader,
                            context: context,
                          ),
                          noOfAyah: surahForHeader.totalAyah,
                          location: QuranUtils.getLocalizedSurahType(
                            type: surahForHeader.type,
                            context: context,
                          ),
                          ayahsLabel: context.l10n.ayahs,
                        ),
                        gapH10,
                      ],
                      if (showBismillah) ...[
                        PageNumberWidget(
                          key: ValueKey('bismillah_${ayah.surahNumber}_$index'),
                          pageNumber: ayah.pageNumber,
                          surahNumber: ayah.surahNumber,
                        ),
                        gapH10,
                      ],
                      _QuranAyahCard(
                        key: ValueKey(
                          'ayah_${ayah.surahNumber}_${ayah.ayahNumber}',
                        ),
                        ayah: ayah,
                        presenter: widget.presenter,
                        isPlayingAyah: isPlayingAyah,
                        showWordByWord: showWordByWord,
                        showTajweed: showTajweed,
                        showTransliteration: showTransliteration,
                        horizontalPadding: widget.bottomPadding,
                        surahsMap: widget.uiState.surahsMap,
                        surahName: widget.uiState.surah?.nameEn,
                        arabicFontSize: arabicFontSize,
                        arabicFontFamily: arabicFontFamily,
                        showArabic: showArabic,
                        showTranslation: showTranslation,
                        translationFontSize: translationFontSize,
                      ),
                    ],
                  ),
                );
              },
            );

            if (!widget.isCurrentPage) return listView;

            return QuranPositionedScrollBar(
              listView: listView,
              controller: widget.presenter.itemScrollController,
              showScrollBar: widget.uiState.ayahs.length > 8,
            );
          },
        );
      },
    );
  }
}

class _QuranAyahCard extends StatelessWidget {
  final AyahEntity ayah;
  final QuranDetailsPresenter presenter;
  final bool isPlayingAyah;
  final bool showWordByWord;
  final bool showTajweed;
  final bool showTransliteration;
  final Map<int, SurahEntity> surahsMap;
  final String? surahName;
  final double arabicFontSize;
  final String arabicFontFamily;
  final bool showArabic;
  final bool showTranslation;
  final double translationFontSize;
  final double horizontalPadding;

  const _QuranAyahCard({
    super.key,
    required this.ayah,
    required this.presenter,
    required this.isPlayingAyah,
    required this.showWordByWord,
    required this.showTajweed,
    required this.showTransliteration,
    required this.surahsMap,
    required this.arabicFontFamily,
    required this.showArabic,
    required this.showTranslation,
    required this.translationFontSize,
    this.surahName,
    this.arabicFontSize = 24.0,
    this.horizontalPadding = 0.0,
  });

  String _getSurahName(BuildContext context) {
    final surah = surahsMap[ayah.surahNumber];
    if (context.isBengali) {
      return surah?.nameBn ?? surahName ?? 'সূরা ${ayah.surahNumber}';
    }
    return surahName ?? surah?.nameEn ?? 'Surah ${ayah.surahNumber}';
  }

  void _navigateToTafsir(BuildContext context) {
    context.navigatorPush(
      TafsirDetailsPage(
        ayah: ayah,
        allAyahsInSurah: presenter.currentUiState.ayahs,
      ),
    );
  }

  void _showOptionsBottomSheet(BuildContext context) {
    QuranOptionsBottomSheet.show(
      context: context,
      title:
          '${_getSurahName(context)} : ${context.l10n.ayah} ${ayah.ayahNumber}',
      showPlayOption: false,
      onSeeTafseerTap: () => _navigateToTafsir(context),
      onBookmarkTap: () => BookmarkBottomSheet.show(
        context: context,
        surahNumber: ayah.surahNumber,
        ayahNumber: ayah.ayahNumber,
        onDone: () => presenter.refreshCollectionFlags(),
      ),
      onPinTap: () => PinBottomSheet.show(
        context: context,
        surahNumber: ayah.surahNumber,
        ayahNumber: ayah.ayahNumber,
        onDone: () => presenter.refreshCollectionFlags(),
      ),
      onCopyFullTap: () {
        final String surahName = _getSurahName(context);
        final List<String> translations = [];
        final List<String> translatorNames = [];

        if (ayah.translation.isNotEmpty) {
          translations.add(ayah.translation);
          translatorNames.add('Sahih International');
        }

        for (final trans in ayah.additionalTranslations) {
          translations.add(trans.text);
          translatorNames.add(trans.name);
        }

        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: ayah.arabicText,
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: translations,
          translatorNames: translatorNames,
        );

        Clipboard.setData(ClipboardData(text: copyText));
        context.showCopySuccessSnackBar(context.l10n.ayahCopiedToClipboard);
      },
      onCopyTranslationTap: () {
        final String surahName = _getSurahName(context);
        final List<String> translations = [];
        final List<String> translatorNames = [];

        if (ayah.translation.isNotEmpty) {
          translations.add(ayah.translation);
          translatorNames.add('Sahih International');
        }

        for (final trans in ayah.additionalTranslations) {
          translations.add(trans.text);
          translatorNames.add(trans.name);
        }

        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: '',
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: translations,
          translatorNames: translatorNames,
        );

        Clipboard.setData(ClipboardData(text: copyText));
        context.showCopySuccessSnackBar(context.l10n.copiedToClipboard);
      },
      onCopyArabicTap: () {
        final String surahName = _getSurahName(context);
        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: ayah.arabicText,
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: [],
          translatorNames: [],
        );

        Clipboard.setData(ClipboardData(text: copyText));
        context.showCopySuccessSnackBar(context.l10n.copiedToClipboard);
      },
      onShareScreenshotTap: () {
        // TODO: Implement share screenshot functionality for Quran
      },
      onShareTap: () async {
        final String surahName = _getSurahName(context);
        final List<String> translations = [];
        final List<String> translatorNames = [];

        if (ayah.translation.isNotEmpty) {
          translations.add(ayah.translation);
          translatorNames.add('Sahih International');
        }

        for (final trans in ayah.additionalTranslations) {
          translations.add(trans.text);
          translatorNames.add(trans.name);
        }

        final String shareText = ShareHelper.formatAyahForSharing(
          arabicText: ayah.arabicText,
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: translations,
          translatorNames: translatorNames,
        );

        await ShareHelper.shareText(text: shareText);
      },
      onReportTap: () async {
        await ShareHelper.reportAyah(
          surahId: ayah.surahNumber,
          ayahId: ayah.ayahNumber,
        );
      },
    );
  }

  List<QuranTranslationItem> _buildTranslationsList(AyahEntity ayah) {
    final List<QuranTranslationItem> translations = [];

    // Add primary translation
    if (ayah.translation.isNotEmpty) {
      translations.add(
        QuranTranslationItem(
          name: 'Sahih International',
          text: ayah.translation,
          isPrimary: true,
        ),
      );
    }

    // Add additional translations
    for (final trans in ayah.additionalTranslations) {
      translations.add(
        QuranTranslationItem(
          name: trans.name,
          text: trans.text,
          isPrimary: false,
        ),
      );
    }

    return translations;
  }

  @override
  Widget build(BuildContext context) {
    Widget? wordByWordWidget;

    if (showWordByWord && ayah.wordByWordData.isNotEmpty) {
      wordByWordWidget = WordByWordAyahWidget(
        words: ayah.wordByWordData,
        arabicFontSize: arabicFontSize,
        arabicFontFamily: arabicFontFamily,
        arabicTextColor: context.colors.textPrimaryColor,
        translationTextColor: context.colors.textSecondaryColor,
        showTajweed: showTajweed,
        showTransliteration: showTransliteration,
        onWordTap: (word) => WordInfoBottomSheet.show(
          context: context,
          word: word,
          arabicFontFamily: arabicFontFamily,
          showTajweed: showTajweed,
        ),
      );
    }

    final List<QuranTranslationItem> translations = _buildTranslationsList(
      ayah,
    );
    final Color resolvedBgColor = isPlayingAyah
        ? context.colors.primaryColor1.withValues(alpha: 0.12)
        : context.colors.cardBgColor;

    return RepaintBoundary(
      child: ContentCard.quran(
        ayahNumber: ayah.ayahNumber,
        arabicText: ayah.arabicText,
        translations: translations,
        note: ayah.isSajdah ? 'This is a verse of prostration (Sajdah)' : null,
        isBookmarked: ayah.isBookmarked,
        bookmarkFolderCount: ayah.bookmarkFolderCount,
        isPinned: ayah.isPinned,
        isSajdah: ayah.isSajdah,
        showArabicText: showArabic,
        showTranslation: showTranslation,
        showNote: ayah.isSajdah,
        showActions: false,
        showOptionsAction: true,
        showWordByWord: showWordByWord && wordByWordWidget != null,
        wordByWordWidget: wordByWordWidget,
        wordByWordData: ayah.wordByWordData,
        showTajweed: showTajweed,
        backgroundColor: resolvedBgColor,
        onCardTap: () => _navigateToTafsir(context),
        onHeaderTrailingPressed: () => _showOptionsBottomSheet(context),
        theme: ContentCardTheme(
          arabicTextStyle: TextStyle(
            fontFamily: arabicFontFamily,
            fontWeight: FontWeight.w400,
            fontSize: arabicFontSize,
            height: 1.7,
            letterSpacing: 0,
          ),
          translationStyle: TextStyle(
            fontSize: translationFontSize,
            fontWeight: FontWeight.normal,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}
