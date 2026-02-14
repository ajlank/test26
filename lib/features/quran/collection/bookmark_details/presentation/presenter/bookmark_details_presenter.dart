import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/collection/bookmark_details/presentation/presenter/bookmark_details_ui_state.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/bookmark_item_entity.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/ayah_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

/// Presenter for BookmarkDetailsPage
class BookmarkDetailsPresenter extends BasePresenter<BookmarkDetailsUiState>
    with CommonPresenterMixin<BookmarkDetailsUiState> {
  final int folderId;
  final String folderName;
  final Color folderColor;

  late final QuranCollectionRepository _collectionRepository;
  late final SurahRepository _surahRepository;
  late final AyahRepository _ayahRepository;

  @override
  late final Obs<BookmarkDetailsUiState> uiState;

  @override
  BookmarkDetailsUiState get currentUiState => uiState.value;

  BookmarkDetailsPresenter({
    required this.folderId,
    required this.folderName,
    required this.folderColor,
  }) {
    uiState = Obs<BookmarkDetailsUiState>(
      BookmarkDetailsUiState.initial(
        folderId: folderId,
        folderName: folderName,
        folderColor: folderColor,
      ),
    );
  }

  @override
  void onInit() {
    super.onInit();
    _collectionRepository = locate<QuranCollectionRepository>();
    _surahRepository = locate<SurahRepository>();
    _ayahRepository = locate<AyahRepository>();
    unawaited(refresh());
  }

  @override
  Future<void> refresh() async {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(isLoading: true);

    final bookmarks = await _collectionRepository.getBookmarkItemsByFolder(
      folderId: folderId,
      folderName: folderName,
      folderColor: folderColor,
    );

    // Load full ayah data for each bookmark
    final List<AyahEntity> ayahs = await _loadAyahsForBookmarks(bookmarks);

    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      isLoading: false,
      bookmarks: bookmarks,
      ayahs: ayahs,
    );
  }

  /// Load full ayah data for each bookmark
  Future<List<AyahEntity>> _loadAyahsForBookmarks(
    List<BookmarkItemEntity> bookmarks,
  ) async {
    final List<AyahEntity> ayahs = [];

    for (final bookmark in bookmarks) {
      final ayah = await _ayahRepository.getAyahBySurahAndAyah(
        surahId: bookmark.surahNumber,
        ayahId: bookmark.ayahNumber,
      );
      if (ayah != null) {
        // Mark as bookmarked
        ayahs.add(ayah.copyWith(isBookmarked: true));
      }
    }

    return ayahs;
  }

  /// Get surah name for a bookmark item
  String getSurahName(int surahNumber) {
    final surah = _surahRepository.getSurahBySerialSync(surahNumber);
    return surah?.name ?? 'Surah $surahNumber';
  }

  /// Get surah english name for a bookmark item
  String getSurahNameEn(int surahNumber) {
    final surah = _surahRepository.getSurahBySerialSync(surahNumber);
    return surah?.nameEn ?? 'Surah $surahNumber';
  }

  /// Get surah entity for navigation
  SurahEntity? getSurahEntity(int surahNumber) {
    return _surahRepository.getSurahBySerialSync(surahNumber);
  }

  /// Remove a bookmark from the folder
  /// Returns true if the folder becomes empty after removal
  Future<bool> removeBookmark(BookmarkItemEntity bookmark) async {
    await _collectionRepository.removeBookmarkFromFolder(
      surahNumber: bookmark.surahNumber,
      ayahNumber: bookmark.ayahNumber,
      folderId: folderId,
    );
    await refresh();
    return currentUiState.ayahs.isEmpty;
  }
}
