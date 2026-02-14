import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/collection/collection_main/domain/entities/bookmark_item_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';

/// UI state for BookmarkDetailsPage
class BookmarkDetailsUiState extends BaseUiState {
  /// List of bookmark items in the folder
  final List<BookmarkItemEntity> bookmarks;

  /// List of full ayah data for each bookmark
  final List<AyahEntity> ayahs;

  /// The folder ID
  final int folderId;

  /// The folder name
  final String folderName;

  /// The folder color
  final Color folderColor;

  const BookmarkDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.bookmarks = const [],
    this.ayahs = const [],
    required this.folderId,
    required this.folderName,
    required this.folderColor,
  });

  factory BookmarkDetailsUiState.initial({
    required int folderId,
    required String folderName,
    required Color folderColor,
  }) {
    return BookmarkDetailsUiState(
      isLoading: true,
      folderId: folderId,
      folderName: folderName,
      folderColor: folderColor,
    );
  }

  @override
  BookmarkDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<BookmarkItemEntity>? bookmarks,
    List<AyahEntity>? ayahs,
    int? folderId,
    String? folderName,
    Color? folderColor,
  }) {
    return BookmarkDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      bookmarks: bookmarks ?? this.bookmarks,
      ayahs: ayahs ?? this.ayahs,
      folderId: folderId ?? this.folderId,
      folderName: folderName ?? this.folderName,
      folderColor: folderColor ?? this.folderColor,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    bookmarks,
    ayahs,
    folderId,
    folderName,
    folderColor,
  ];
}
