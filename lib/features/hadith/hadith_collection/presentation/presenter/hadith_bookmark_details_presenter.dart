import 'dart:async';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_bookmark_details_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';

/// Presenter for HadithBookmarkDetailsPage
class HadithBookmarkDetailsPresenter
    extends BasePresenter<HadithBookmarkDetailsUiState>
    with CommonPresenterMixin<HadithBookmarkDetailsUiState> {
  final int folderId;
  final String folderName;
  final int folderColorValue;

  late final HadithBookmarkRepository _bookmarkRepository;
  late final HadithRepository _hadithRepository;

  @override
  late final Obs<HadithBookmarkDetailsUiState> uiState;

  @override
  HadithBookmarkDetailsUiState get currentUiState => uiState.value;

  HadithBookmarkDetailsPresenter({
    required this.folderId,
    required this.folderName,
    required this.folderColorValue,
  }) {
    uiState = Obs<HadithBookmarkDetailsUiState>(
      HadithBookmarkDetailsUiState.initial(
        folderId: folderId,
        folderName: folderName,
        folderColorValue: folderColorValue,
      ),
    );
  }

  @override
  void onInit() {
    super.onInit();
    _bookmarkRepository = locate<HadithBookmarkRepository>();
    _hadithRepository = locate<HadithRepository>();
    unawaited(refresh());
  }

  /// Get current language code from settings
  String get _languageCode => locate<HadithLanguageService>().getLanguageCode();

  @override
  Future<void> refresh() async {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isLoading: true);

    final bookmarks = await _bookmarkRepository.getBookmarksByFolderId(
      folderId,
    );

    // Load full hadith data for each bookmark
    final List<HadithDetailEntity> hadiths = await _loadHadithsForBookmarks(
      bookmarks,
    );

    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      isLoading: false,
      bookmarks: bookmarks,
      hadiths: hadiths,
    );
  }

  /// Mapping of display names to internal database book names
  /// Used for loading old bookmarks that stored display names
  static const Map<String, String> _displayToInternalBookName = {
    // Bengali display names
    'সহিহ বুখারী': 'bukhari',
    'সহীহ বুখারী': 'bukhari',
    'সহিহ মুসলিম': 'muslim',
    'সহীহ মুসলিম': 'muslim',
    'সুনান আবু দাউদ': 'abudawud',
    'সুনানে আবু দাউদ': 'abudawud',
    'জামে তিরমিযী': 'tirmidhi',
    'জামে তিরমিজী': 'tirmidhi',
    'সুনান নাসাঈ': 'nasai',
    'সুনানে নাসাঈ': 'nasai',
    'সুনান ইবনে মাজাহ': 'ibnmajah',
    'সুনানে ইবনে মাজাহ': 'ibnmajah',
    'মুয়াত্তা মালিক': 'malik',
    'রিয়াদুস সালিহীন': 'riyadussalihin',
    // English display names
    'Sahih Bukhari': 'bukhari',
    'Sahih al-Bukhari': 'bukhari',
    'Sahih Muslim': 'muslim',
    'Sunan Abu Dawud': 'abudawud',
    'Jami at-Tirmidhi': 'tirmidhi',
    'Sunan an-Nasai': 'nasai',
    'Sunan Ibn Majah': 'ibnmajah',
    'Muwatta Malik': 'malik',
    'Riyad as-Salihin': 'riyadussalihin',
  };

  /// Convert display book name to internal database name
  String _getInternalBookName(String bookName) {
    // First check if it's already an internal name (lowercase without spaces)
    if (bookName == bookName.toLowerCase() && !bookName.contains(' ')) {
      return bookName;
    }
    // Try to find in mapping
    return _displayToInternalBookName[bookName] ?? bookName;
  }

  /// Load full hadith data for each bookmark
  /// If hadith data can't be loaded from database, creates a placeholder entity from bookmark data
  Future<List<HadithDetailEntity>> _loadHadithsForBookmarks(
    List<HadithBookmarkEntity> bookmarks,
  ) async {
    final List<HadithDetailEntity> hadiths = [];

    for (final bookmark in bookmarks) {
      // Convert display name to internal name for database lookup
      final internalBookName = _getInternalBookName(bookmark.bookName);

      // Try to load full hadith data from database
      final hadith = await _hadithRepository.getHadithByNumber(
        internalBookName,
        bookmark.hadithId,
        languageCode: _languageCode,
      );

      if (hadith != null) {
        // Ensure internalBookName is set for navigation
        final hadithWithInternalName = HadithDetailEntity(
          chapterId: hadith.chapterId,
          sectionId: hadith.sectionId,
          hadithId: hadith.hadithId,
          narrator: hadith.narrator,
          content: hadith.content,
          arabicText: hadith.arabicText,
          arabicTextWithoutDiacritics: hadith.arabicTextWithoutDiacritics,
          note: hadith.note,
          gradeId: hadith.gradeId,
          grade: hadith.grade,
          bookName: hadith.bookName,
          bookNameEn: hadith.bookNameEn,
          internalBookName: internalBookName,
          colorCode: hadith.colorCode,
          chapterName: hadith.chapterName,
          sectionName: hadith.sectionName,
        );
        hadiths.add(hadithWithInternalName);
      } else {
        // Create placeholder entity from bookmark data when database lookup fails
        // This ensures bookmarks are shown even if book isn't downloaded
        hadiths.add(_createPlaceholderHadith(bookmark));
      }
    }

    return hadiths;
  }

  /// Creates a placeholder HadithDetailEntity from bookmark data
  /// Used when full hadith data can't be loaded from database
  HadithDetailEntity _createPlaceholderHadith(HadithBookmarkEntity bookmark) {
    final internalBookName = _getInternalBookName(bookmark.bookName);
    return HadithDetailEntity(
      chapterId: bookmark.chapterId,
      sectionId: 0,
      hadithId: bookmark.hadithId,
      bookName: bookmark.bookName,
      internalBookName: internalBookName,
      content:
          'Hadith data not available. Please download the book to view full content.',
    );
  }

  /// Remove a bookmark from the folder
  Future<void> removeBookmark(HadithBookmarkEntity bookmark) async {
    await _bookmarkRepository.saveBookmarksForHadith(
      hadithId: bookmark.hadithId,
      bookName: bookmark.bookName,
      chapterId: bookmark.chapterId,
      selectedFolderIds: {}, // Empty set removes from all folders
    );
    await refresh();
  }

  /// Remove a specific bookmark from just this folder
  Future<void> removeBookmarkFromFolder(HadithBookmarkEntity bookmark) async {
    // Get current bookmarks for this hadith
    final existingBookmarks = await _bookmarkRepository.getBookmarksForHadith(
      hadithId: bookmark.hadithId,
      bookName: bookmark.bookName,
      chapterId: bookmark.chapterId,
    );

    // Get folder IDs excluding current folder
    final Set<int> remainingFolderIds = existingBookmarks
        .where((b) => b.folderId != folderId)
        .map((b) => b.folderId)
        .toSet();

    // Save with remaining folders (effectively removes from current folder)
    await _bookmarkRepository.saveBookmarksForHadith(
      hadithId: bookmark.hadithId,
      bookName: bookmark.bookName,
      chapterId: bookmark.chapterId,
      selectedFolderIds: remainingFolderIds,
    );

    await refresh();
  }

  /// Get the hadith entity for a bookmark at a specific index
  HadithDetailEntity? getHadithAt(int index) {
    if (index < 0 || index >= currentUiState.hadiths.length) return null;
    return currentUiState.hadiths[index];
  }

  /// Get the bookmark entity at a specific index
  HadithBookmarkEntity? getBookmarkAt(int index) {
    if (index < 0 || index >= currentUiState.bookmarks.length) return null;
    return currentUiState.bookmarks[index];
  }
}
