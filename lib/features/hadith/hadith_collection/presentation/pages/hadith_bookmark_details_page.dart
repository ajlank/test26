import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_bookmark_details_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_bookmark_details_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/widgets/hadith_bookmark_item_options_bottom_sheet.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/shared/external_libs/flutter_toast/custom_toast.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

/// Page showing all bookmarked hadiths in a folder
class HadithBookmarkDetailsPage extends StatefulWidget {
  final int folderId;
  final String folderName;
  final int folderColorValue;

  const HadithBookmarkDetailsPage({
    super.key,
    required this.folderId,
    required this.folderName,
    required this.folderColorValue,
  });

  @override
  State<HadithBookmarkDetailsPage> createState() =>
      _HadithBookmarkDetailsPageState();
}

class _HadithBookmarkDetailsPageState extends State<HadithBookmarkDetailsPage> {
  late final HadithBookmarkDetailsPresenter _presenter;
  late final SettingsPresenter _settingsPresenter;

  @override
  void initState() {
    super.initState();
    _settingsPresenter = locate<SettingsPresenter>();
    _presenter = HadithBookmarkDetailsPresenter(
      folderId: widget.folderId,
      folderName: widget.folderName,
      folderColorValue: widget.folderColorValue,
    );
  }

  Future<void> _navigateToHadith(
    HadithDetailEntity hadith,
    HadithBookmarkEntity bookmark,
  ) async {
    final repository = locate<HadithRepository>();
    final languageCode = locate<HadithLanguageService>().getLanguageCode();

    // Capture localized string before async calls
    final chapterLabel = context.l10n.chapter;

    // Get internal book name for database queries
    final internalBookName = hadith.internalBookName ?? bookmark.bookName;

    // Load proper book entity from database
    HadithBookEntity book = HadithBookEntity(
      id: 0,
      titleBn: hadith.bookName ?? bookmark.bookName,
      titleEn: hadith.bookName ?? bookmark.bookName,
      titleAr: hadith.bookName ?? bookmark.bookName,
      numberOfHadisBn: 0,
      numberOfHadisEn: 0,
      abvrCode: hadith.iconText,
      bookName: internalBookName,
      colorCode: hadith.colorCode,
    );

    try {
      final books = await repository.getAllBooks(languageCode: languageCode);
      for (final b in books) {
        if (b.bookName == internalBookName) {
          book = b;
          break;
        }
      }
    } catch (_) {
      // Fallback to minimal book entity
    }

    // Load proper chapter entity from database
    HadithChapterEntity chapter = HadithChapterEntity(
      chapterId: bookmark.chapterId,
      title: hadith.chapterName ?? '$chapterLabel ${bookmark.chapterId}',
    );

    try {
      final loadedChapter = await repository.getChapterById(
        book.bookName,
        bookmark.chapterId,
        languageCode: languageCode,
      );
      if (loadedChapter != null) {
        chapter = loadedChapter;
      }
    } catch (_) {
      // Fallback to minimal chapter entity
    }

    if (!mounted) return;

    context.navigatorPush(
      HadithListPage(
        book: book,
        chapter: chapter,
        scrollToHadithId: hadith.hadithId,
      ),
    );
  }

  Future<void> _confirmDelete(
    HadithBookmarkEntity bookmark,
    HadithDetailEntity hadith,
  ) async {
    final hadithLabel =
        '${hadith.bookName ?? bookmark.bookName} - Hadith ${hadith.hadithId}';
    await RemoveDialog.show(
      context: context,
      title: hadithLabel,
      onRemove: () async {
        await _presenter.removeBookmarkFromFolder(bookmark);
      },
    );
  }

  void _showOptionsBottomSheet(
    HadithDetailEntity hadith,
    HadithBookmarkEntity bookmark,
  ) {
    final hadithLabel =
        '${hadith.bookName ?? bookmark.bookName} - Hadith ${hadith.hadithId}';
    HadithBookmarkItemOptionsBottomSheet.show(
      context: context,
      title: hadithLabel,
      onGoToHadithTap: () => _navigateToHadith(hadith, bookmark),
      onRemoveTap: () => _confirmDelete(bookmark, hadith),
      onCopyTap: () => _copyHadith(hadith),
      onShareTap: () => _shareHadith(hadith),
      onReportTap: () => _reportHadith(hadith),
    );
  }

  void _reportHadith(HadithDetailEntity hadith) {
    // TODO: Implement report functionality
    showMessage(message: 'Report feature coming soon');
  }

  Future<void> _copyHadith(HadithDetailEntity hadith) async {
    final buffer = StringBuffer();

    // Add Arabic text if available
    if (hadith.arabicText != null && hadith.arabicText!.isNotEmpty) {
      buffer.writeln(hadith.arabicText);
      buffer.writeln();
    }

    // Add narrator if available
    if (hadith.narrator != null && hadith.narrator!.isNotEmpty) {
      buffer.writeln(hadith.narrator);
      buffer.writeln();
    }

    // Add translation/content if available
    if (hadith.content != null && hadith.content!.isNotEmpty) {
      buffer.writeln(hadith.content);
      buffer.writeln();
    }

    // Add reference
    buffer.write('- ${hadith.reference}');

    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (mounted) {
      showMessage(message: 'Hadith copied to clipboard');
    }
  }

  Future<void> _shareHadith(HadithDetailEntity hadith) async {
    // For now, copy to clipboard (share functionality can be enhanced later)
    await _copyHadith(hadith);
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<HadithBookmarkDetailsPresenter>(
      presenter: _presenter,
      builder: () {
        final HadithBookmarkDetailsUiState uiState = _presenter.uiState.value;

        return PresentableWidgetBuilder<SettingsPresenter>(
          presenter: _settingsPresenter,
          builder: () {
            final settingsState = _settingsPresenter.currentUiState;

            return Scaffold(
              appBar: CustomAppBar(title: widget.folderName),
              body: uiState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : uiState.hadiths.isEmpty
                  ? _EmptyState(themeColor: themeColor)
                  : ListView.builder(
                      padding: EdgeInsets.only(
                        top: tenPx,
                        bottom:
                            thirtyTwoPx + MediaQuery.of(context).padding.bottom,
                      ),
                      itemCount: uiState.hadiths.length,
                      itemBuilder: (context, index) {
                        final hadith = uiState.hadiths[index];
                        final bookmark = uiState.bookmarks[index];

                        return _HadithBookmarkCard(
                          hadith: hadith,
                          bookmark: bookmark,
                          settingsState: settingsState,
                          onOptionsPressed: () =>
                              _showOptionsBottomSheet(hadith, bookmark),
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

/// Widget for displaying a single hadith bookmark card
class _HadithBookmarkCard extends StatelessWidget {
  const _HadithBookmarkCard({
    required this.hadith,
    required this.bookmark,
    required this.settingsState,
    required this.onOptionsPressed,
  });

  final HadithDetailEntity hadith;
  final HadithBookmarkEntity bookmark;
  final dynamic settingsState;
  final VoidCallback onOptionsPressed;

  @override
  Widget build(BuildContext context) {
    // Create configuration object using settings
    final ContentCardConfig config = ContentCardConfig(
      itemId: hadith.hadithId,
      showArabic: settingsState.showArabic,
      showTranslation: true,
      showTransliteration: false,
      showNarrator: true,
      showReference: false,
      showTashkeel: settingsState.showTashkeel,
      isBookmarked: true,
      bookmarkCount: 1,
      arabicFontSize: settingsState.arabicFontSize,
      translationFontSize: settingsState.translationFontSize,
    );

    // Build actions with only options callback (for the 3-dot menu)
    final ContentCardActions actions = ContentCardActions(
      onOptions: onOptionsPressed,
    );

    // Build card using builder service
    final Widget card = ContentCardBuilder.buildHadithDetailCard(
      context: context,
      hadith: hadith,
      config: config,
      actions: actions,
    );

    return Padding(
      padding: EdgeInsets.only(bottom: tenPx),
      child: card,
    );
  }
}

/// Empty state widget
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
          gapH10,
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
