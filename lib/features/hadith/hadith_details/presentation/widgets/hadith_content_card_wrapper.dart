import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/content_card_builder.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_presenter.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_content_action_service.dart';
import 'package:one_ummah/shared/models/content_card_config.dart';

/// Wrapper widget for building a single hadith card using ContentCardBuilder service
/// This provides caching, theme management, and responsive layout.
/// Wraps content in RepaintBoundary for screenshot capture functionality.
class HadithContentCardWrapper extends StatefulWidget {
  const HadithContentCardWrapper({
    super.key,
    required this.presenter,
    required this.hadith,
    required this.index,
    required this.interactionService,
  });

  final HadithDetailsPresenter presenter;
  final HadithEntity hadith;
  final int index;
  final HadithContentActionService interactionService;

  @override
  State<HadithContentCardWrapper> createState() =>
      _HadithContentCardWrapperState();
}

class _HadithContentCardWrapperState extends State<HadithContentCardWrapper> {
  // GlobalKey for capturing screenshot of this specific card
  final GlobalKey _screenshotKey = GlobalKey();

  late final HadithBookmarkRepository _bookmarkRepository =
      locate<HadithBookmarkRepository>();
  late final HadithPinRepository _pinRepository = locate<HadithPinRepository>();

  bool _isBookmarked = false;
  int _bookmarkFolderCount = 0;
  bool _isPinned = false;

  @override
  void initState() {
    super.initState();
    _refreshCollectionStatus();
  }

  Future<void> _refreshCollectionStatus() async {
    final String bookNameForStorage = widget.hadith.bookName ?? '';
    final int chapterId = widget.hadith.categoryId;

    if (bookNameForStorage.isEmpty || chapterId == 0) {
      if (!mounted) return;
      setState(() {
        _isBookmarked = false;
        _bookmarkFolderCount = 0;
        _isPinned = false;
      });
      return;
    }

    final bookmarks = await _bookmarkRepository.getBookmarksForHadith(
      hadithId: widget.hadith.id,
      bookName: bookNameForStorage,
      chapterId: chapterId,
    );

    final folders = await _pinRepository.getAllPinFolders();
    bool isPinned = false;
    for (final folder in folders) {
      if (await _pinRepository.isHadithPinned(
        hadithId: widget.hadith.id,
        bookName: bookNameForStorage,
        chapterId: chapterId,
        folderId: folder.id,
      )) {
        isPinned = true;
        break;
      }
    }

    if (!mounted) return;
    setState(() {
      _isBookmarked = bookmarks.isNotEmpty;
      _bookmarkFolderCount = bookmarks.length;
      _isPinned = isPinned;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Create configuration object (clean API)
    final ContentCardConfig config = ContentCardConfig(
      itemId: widget.hadith.id,
      showArabic: true,
      showTranslation: true,
      showTransliteration: false, // Hadith doesn't have transliteration
      showNarrator: true, // Show narrator information
      showReference: false, // Hide reference for Hadith
      isBookmarked: _isBookmarked,
      isPinned: _isPinned,
      bookmarkCount: _bookmarkFolderCount,
    );

    // Get actions from interaction service with screenshot key
    final ContentCardActions actions =
        HadithContentActionService(
          config: HadithContentActionConfig(
            onBookmarkChanged: _refreshCollectionStatus,
            onPinChanged: _refreshCollectionStatus,
          ),
        ).buildActionsForHadithEntity(
          context: context,
          hadith: widget.hadith,
          screenshotKey: _screenshotKey,
        );

    // Build card using builder service (with caching and theming)
    final Widget card = ContentCardBuilder.buildHadithCard(
      context: context,
      hadith: widget.hadith,
      config: config,
      actions: actions,
    );

    // Wrap with RepaintBoundary for screenshot capture
    return RepaintBoundary(key: _screenshotKey, child: card);
  }
}
