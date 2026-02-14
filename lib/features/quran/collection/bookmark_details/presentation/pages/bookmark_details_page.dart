import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/collection/bookmark_details/presentation/presenter/bookmark_details_presenter.dart';
import 'package:one_ummah/features/quran/collection/bookmark_details/presentation/presenter/bookmark_details_ui_state.dart';
import 'package:one_ummah/features/quran/collection/bookmark_details/presentation/widgets/bookmark_item_options_bottom_sheet.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/bookmark_item_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/pages/quran_details_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/widgets/content_card/content_card.dart';

/// Page showing all bookmarks in a folder
class BookmarkDetailsPage extends StatefulWidget {
  final int folderId;
  final String folderName;
  final Color folderColor;

  const BookmarkDetailsPage({
    super.key,
    required this.folderId,
    required this.folderName,
    required this.folderColor,
  });

  @override
  State<BookmarkDetailsPage> createState() => _BookmarkDetailsPageState();
}

class _BookmarkDetailsPageState extends State<BookmarkDetailsPage> {
  late final BookmarkDetailsPresenter _presenter;
  late final SettingsPresenter _settingsPresenter;

  @override
  void initState() {
    super.initState();
    _settingsPresenter = locate<SettingsPresenter>();
    _presenter = BookmarkDetailsPresenter(
      folderId: widget.folderId,
      folderName: widget.folderName,
      folderColor: widget.folderColor,
    );
  }

  void _navigateToAyah(BookmarkItemEntity bookmark) {
    final surah = _presenter.getSurahEntity(bookmark.surahNumber);
    if (surah != null) {
      context.navigatorPush(
        QuranDetailsPage(surah: surah, initialAyahNumber: bookmark.ayahNumber),
      );
    }
  }

  Future<void> _confirmDelete(BookmarkItemEntity bookmark) async {
    await RemoveDialog.show(
      context: context,
      title: 'Surah ${bookmark.surahNumber} : Ayah ${bookmark.ayahNumber}',
      onRemove: () async {
        final isEmpty = await _presenter.removeBookmark(bookmark);
        if (isEmpty && mounted) {
          context.navigatorPop();
        }
      },
    );
  }

  void _showOptionsBottomSheet(AyahEntity ayah, BookmarkItemEntity bookmark) {
    final surahName = _presenter.getSurahNameEn(ayah.surahNumber);
    BookmarkItemOptionsBottomSheet.show(
      context: context,
      title: '$surahName : ${ayah.ayahNumber}',
      onDirectTap: () => _navigateToAyah(bookmark),
      onRemoveTap: () => _confirmDelete(bookmark),
      onCopyTap: () => _copyAyah(ayah),
      onShareTap: () => _shareAyah(ayah),
      onReportTap: () {
        // TODO: Implement report functionality
      },
    );
  }

  Future<void> _copyAyah(AyahEntity ayah) async {
    final surahName = _presenter.getSurahNameEn(ayah.surahNumber);
    final buffer = StringBuffer();
    buffer.writeln(ayah.arabicText);
    buffer.writeln();
    buffer.writeln(ayah.translation);
    buffer.writeln();
    buffer.write('- $surahName ${ayah.surahNumber}:${ayah.ayahNumber}');

    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (mounted) {
      showCopySuccessMessage(message: context.l10n.ayahCopiedToClipboard);
    }
  }

  Future<void> _shareAyah(AyahEntity ayah) async {
    final surahName = _presenter.getSurahNameEn(ayah.surahNumber);
    final buffer = StringBuffer();
    buffer.writeln(ayah.arabicText);
    buffer.writeln();
    buffer.writeln(ayah.translation);
    buffer.writeln();
    buffer.write('- $surahName ${ayah.surahNumber}:${ayah.ayahNumber}');

    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (mounted) {
      showCopySuccessMessage(message: context.l10n.ayahCopiedToClipboard);
    }
  }

  List<QuranTranslationItem> _buildTranslations(AyahEntity ayah) {
    final List<QuranTranslationItem> translations = [];

    if (ayah.translation.isNotEmpty) {
      translations.add(
        QuranTranslationItem(
          name: 'Sahih International',
          text: ayah.translation,
          isPrimary: true,
        ),
      );
    }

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
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<BookmarkDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final BookmarkDetailsUiState uiState = _presenter.uiState.value;

        return PresentableWidgetBuilder<SettingsPresenter>(
          presenter: _settingsPresenter,
          builder: () {
            final selectedFont =
                _settingsPresenter.currentUiState.selectedArabicFont;
            final arabicFontFamily = selectedFont.fontFamily;
            final arabicFontSize = twentyFourPx;

            return Scaffold(
              appBar: CustomAppBar(title: widget.folderName),
              body: uiState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : uiState.ayahs.isEmpty
                  ? _EmptyState(themeColor: themeColor)
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: tenPx,
                        vertical: tenPx,
                      ),
                      itemCount: uiState.ayahs.length,
                      itemBuilder: (context, index) {
                        final ayah = uiState.ayahs[index];
                        final bookmark = uiState.bookmarks[index];
                        final surahName = _presenter.getSurahNameEn(
                          ayah.surahNumber,
                        );

                        return Padding(
                          padding: EdgeInsets.only(bottom: sixteenPx),
                          child: ContentCard.quran(
                            ayahNumber: ayah.ayahNumber,
                            surahAyahLabel: '$surahName : ${ayah.ayahNumber}',
                            arabicText: ayah.arabicText,
                            translations: _buildTranslations(ayah),
                            note: ayah.isSajdah
                                ? 'This is a verse of prostration (Sajdah)'
                                : null,
                            isBookmarked: true,
                            isPinned: ayah.isPinned,
                            isSajdah: ayah.isSajdah,
                            showArabicText: true,
                            showTranslation: true,
                            showNote: ayah.isSajdah,
                            showActions: false,
                            showOptionsAction: true,
                            showAyahNumberBadge: false,
                            onHeaderTrailingPressed: () =>
                                _showOptionsBottomSheet(ayah, bookmark),
                            backgroundColor: themeColor.cardBgColor,
                            theme: ContentCardTheme(
                              arabicTextStyle: TextStyle(
                                fontFamily: arabicFontFamily,
                                fontWeight: FontWeight.w400,
                                fontSize: arabicFontSize,
                                height: 1.7,
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            );
          },
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.themeColor});

  final AppThemeColor themeColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            SvgPath.icBoxSearch,
            colorFilter: ColorFilter.mode(
              themeColor.primaryColor,
              BlendMode.srcIn,
            ),
          ),
          gapH15,
          Text(
            context.l10n.noBookmarksFound,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: themeColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
