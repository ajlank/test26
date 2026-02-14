import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/core/utils/share_helper.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/pin_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/widgets/quran_options_bottom_sheet.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/pages/tafsir_details_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Card widget for displaying an Ayah in Daily Ayah page
/// Uses ContentCard.quran to match the Quran reading screen design
class AyahContentCard extends StatelessWidget {
  const AyahContentCard({super.key, required this.ayah});

  final AyahEntity ayah;

  @override
  Widget build(BuildContext context) {
    // Get Arabic font settings
    final settingsPresenter = locate<SettingsPresenter>();
    final selectedFont = settingsPresenter.currentUiState.selectedArabicFont;
    final arabicFontFamily = selectedFont.fontFamily;
    final arabicFontSize = settingsPresenter.currentUiState.arabicFontSize;

    // Format the Surah name and Ayah number using QuranUtils with localization
    final String surahAyahLabel = QuranUtils.formatSurahAyahLocalized(
      surahNumber: ayah.surahNumber,
      ayahNumber: ayah.ayahNumber,
      context: context,
    );

    // Convert TranslationData to QuranTranslationItem for ContentCard
    final List<QuranTranslationItem> translations = ayah.additionalTranslations
        .map(
          (TranslationData t) =>
              QuranTranslationItem(name: t.name, text: t.text),
        )
        .toList();

    return ContentCard.quran(
      ayahNumber: ayah.ayahNumber,
      surahAyahLabel: surahAyahLabel,
      arabicText: ayah.arabicText,
      translations: translations,
      note: ayah.isSajdah ? 'This is a verse of prostration (Sajdah)' : null,
      isBookmarked: ayah.isBookmarked,
      isPinned: ayah.isPinned,
      isSajdah: ayah.isSajdah,
      showArabicText: true,
      showTranslation: true,
      showNote: ayah.isSajdah,
      showActions: false,
      showOptionsAction: true,
      showAyahNumberBadge: false,
      backgroundColor: context.colors.cardBgColor,
      onHeaderTrailingPressed: () =>
          _showOptionsBottomSheet(context, surahAyahLabel),
      theme: ContentCardTheme(
        arabicTextStyle: TextStyle(
          fontFamily: arabicFontFamily,
          fontWeight: FontWeight.w400,
          fontSize: arabicFontSize,
          height: 1.7,
          letterSpacing: 0,
        ),
      ),
    );
  }

  void _showOptionsBottomSheet(BuildContext context, String title) {
    QuranOptionsBottomSheet.show(
      context: context,
      title: title,
      showDirectOption: true,
      showPlayOption: false,
      onDirectTap: () {
        final SurahRepository repository = locate<SurahRepository>();
        final surah = repository.getSurahBySerialSync(ayah.surahNumber);
        if (surah == null) {
          showMessage(message: 'Unable to open this Surah right now.');
          return;
        }

        context.navigatorPush(
          QuranDetailsPage(surah: surah, initialAyahNumber: ayah.ayahNumber),
        );
      },
      onSeeTafseerTap: () {
        context.navigatorPush(
          TafsirDetailsPage(ayah: ayah, allAyahsInSurah: [ayah]),
        );
      },
      onBookmarkTap: () {
        BookmarkBottomSheet.show(
          context: context,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
        );
      },
      onPinTap: () {
        PinBottomSheet.show(
          context: context,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
        );
      },
      onCopyFullTap: () {
        final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
        final List<String> translations = ayah.additionalTranslations
            .map((t) => t.text)
            .toList();
        final List<String> translatorNames = ayah.additionalTranslations
            .map((t) => t.name)
            .toList();

        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: ayah.arabicText,
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: translations,
          translatorNames: translatorNames,
        );

        Clipboard.setData(ClipboardData(text: copyText));
        showCopySuccessMessage(message: context.l10n.ayahCopiedToClipboard);
      },
      onCopyTranslationTap: () {
        final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
        final List<String> translations = ayah.additionalTranslations
            .map((t) => t.text)
            .toList();
        final List<String> translatorNames = ayah.additionalTranslations
            .map((t) => t.name)
            .toList();

        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: '',
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: translations,
          translatorNames: translatorNames,
        );

        Clipboard.setData(ClipboardData(text: copyText));
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      },
      onCopyArabicTap: () {
        final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
        final String copyText = ShareHelper.formatAyahForSharing(
          arabicText: ayah.arabicText,
          surahName: surahName,
          surahNumber: ayah.surahNumber,
          ayahNumber: ayah.ayahNumber,
          translations: [],
          translatorNames: [],
        );

        Clipboard.setData(ClipboardData(text: copyText));
        showCopySuccessMessage(message: context.l10n.copiedToClipboard);
      },
      onShareScreenshotTap: () {
        // TODO: Implement share screenshot functionality for Quran
      },
      onShareTap: () async {
        final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
        final List<String> translations = ayah.additionalTranslations
            .map((t) => t.text)
            .toList();
        final List<String> translatorNames = ayah.additionalTranslations
            .map((t) => t.name)
            .toList();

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
}
