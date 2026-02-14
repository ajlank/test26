import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_chapters_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/widgets/hadith_chapters_shimmer.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_list_page.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/pages/hadith_sections_page.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/components/dialogs/hadith_download_dialog.dart';
import 'package:one_ummah/shared/widgets/hadith/hadith_item_list_page.dart';

/// Page for displaying chapters of a Hadith Book
/// Uses generic HadithItemListPage for consistent design
class HadithChaptersPage extends StatefulWidget {
  const HadithChaptersPage({super.key, required this.book});

  final HadithBookEntity book;

  @override
  State<HadithChaptersPage> createState() => _HadithChaptersPageState();
}

class _HadithChaptersPageState extends State<HadithChaptersPage> {
  late final HadithChaptersPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = locate<HadithChaptersPresenter>();
  }

  HadithBookEntity get book => widget.book;

  @override
  Widget build(BuildContext context) {
    return PresentableWidgetBuilder<HadithChaptersPresenter>(
      presenter: _presenter,
      onInit: () => _presenter.initWithBook(book),
      builder: () {
        final uiState = _presenter.currentUiState;
        final settingsPresenter = locate<SettingsPresenter>();
        final languageCode =
            settingsPresenter.currentUiState.selectedHadithLanguage == 'Bengali'
            ? 'bn'
            : 'en';

        // Show download prompt if book requires download
        if (uiState.requiresDownload) {
          return _buildDownloadRequiredPage(context, languageCode);
        }

        return HadithItemListPage<HadithChapterEntity>(
          title: 'Hadith Chapters',
          subTitle: context.l10n.totalHadithCount(
            book.getNumberOfHadis(languageCode).toLocalizedString(context),
          ),
          items: uiState.filteredChapters,
          searchHint: context.l10n.searchByChapterName,
          getId: (chapter) => '${chapter.chapterId}',
          getTitle: (chapter) => chapter.title,
          getSubtitle: (chapter) => _getSubtitle(context, chapter),
          onItemTap: (context, chapter) =>_onChapterTap(context, chapter),
          onSearchChanged: _presenter.searchChapters,
          isLoading: uiState.isLoading,
          shimmerWidget: const HadithChaptersShimmer(),
          itemVerticalPadding: twelvePx,
        );
      },
    );
  }

  Widget _buildDownloadRequiredPage(BuildContext context, String languageCode) {
    return Scaffold(
      appBar: AppBar(title: Text(book.getTitle(languageCode))),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(twentyFourPx),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.download_rounded,
                size: sixtyPx,
                color: context.colors.primaryColor,
              ),
              SizedBox(height: sixteenPx),
              Text(
                context.l10n.downloadBook,
                style: context.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: eightPx),
              Text(
                context.l10n.downloadBookConfirmation,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.subTitleColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: twentyFourPx),
              ElevatedButton(
                onPressed: () => _downloadBook(context, languageCode),
                child: Text(context.l10n.download),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _downloadBook(BuildContext context, String languageCode) async {
    final downloaded = await HadithDownloadDialog.show(
      context,
      book: book,
      languageCode: languageCode,
    );
    if (downloaded && context.mounted) {
      _presenter.reloadChapters();
    }
  }

  String? _getSubtitle(BuildContext context, HadithChapterEntity chapter) {
    final (start, end) = chapter.getHadisRangeNumbers();
    if (start != null && end != null) {
      return context.l10n.hadithRange(
        start.toLocalizedString(context),
        end.toLocalizedString(context),
      );
    }
    // If parsing failed but we have a hadisRange string, still use localization
    // by extracting any numbers from the string (handles Bengali numerals too)
    if (chapter.hadisRange != null && chapter.hadisRange!.isNotEmpty) {
      final numbers = _extractNumbers(chapter.hadisRange!);
      if (numbers.length >= 2) {
        return context.l10n.hadithRange(
          numbers[0].toLocalizedString(context),
          numbers[1].toLocalizedString(context),
        );
      } else if (numbers.length == 1) {
        return context.l10n.hadithRange(
          numbers[0].toLocalizedString(context),
          numbers[0].toLocalizedString(context),
        );
      }
    }
    return null;
  }

  /// Extracts all numbers from a string, handling both ASCII and Bengali numerals
  List<int> _extractNumbers(String text) {
    // Convert Bengali numerals to ASCII numerals
    const bengaliDigits = '০১২৩৪৫৬৭৮৯';
    const asciiDigits = '0123456789';
    String normalized = text;
    for (int i = 0; i < bengaliDigits.length; i++) {
      normalized = normalized.replaceAll(bengaliDigits[i], asciiDigits[i]);
    }
    // Extract all numbers from the normalized string
    final regex = RegExp(r'\d+');
    return regex
        .allMatches(normalized)
        .map((m) => int.parse(m.group(0)!))
        .toList();
  }

  Future<void> _onChapterTap(
    BuildContext context,
    HadithChapterEntity chapter,
  ) async {
    final settingsPresenter = locate<SettingsPresenter>();
    final languageCode =
        settingsPresenter.currentUiState.selectedHadithLanguage == 'Bengali'
        ? 'bn'
        : 'en';

    // Check if database needs to be downloaded
    final downloadService = locate<HadithDownloadService>();
    final isDownloaded = await downloadService.isBookDownloaded(
      book.bookName,
      languageCode,
    );

    if (!isDownloaded && context.mounted) {
      final downloaded = await HadithDownloadDialog.show(
        context,
        book: book,
        languageCode: languageCode,
      );
      if (!downloaded || !context.mounted) return;
    }

    if (!context.mounted) return;

    final hasSections = await _presenter.chapterHasSections(chapter.chapterId);
    if (!context.mounted) return;

    if (hasSections) {
      context.navigatorPush(HadithSectionsPage(book: book, chapter: chapter));
    } else {
      context.navigatorPush(HadithListPage(book: book, chapter: chapter));
    }
  }
}
