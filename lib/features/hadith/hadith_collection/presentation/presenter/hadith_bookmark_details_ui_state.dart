import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/entities/hadith_bookmark_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';

/// UI state for HadithBookmarkDetailsPage
class HadithBookmarkDetailsUiState extends BaseUiState {
  /// List of bookmark items in the folder
  final List<HadithBookmarkEntity> bookmarks;

  /// List of full hadith data for each bookmark
  final List<HadithDetailEntity> hadiths;

  /// The folder ID
  final int folderId;

  /// The folder name
  final String folderName;

  /// The folder color value
  final int folderColorValue;

  const HadithBookmarkDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.bookmarks = const [],
    this.hadiths = const [],
    required this.folderId,
    required this.folderName,
    required this.folderColorValue,
  });

  factory HadithBookmarkDetailsUiState.initial({
    required int folderId,
    required String folderName,
    required int folderColorValue,
  }) {
    return HadithBookmarkDetailsUiState(
      isLoading: true,
      folderId: folderId,
      folderName: folderName,
      folderColorValue: folderColorValue,
    );
  }

  @override
  HadithBookmarkDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<HadithBookmarkEntity>? bookmarks,
    List<HadithDetailEntity>? hadiths,
    int? folderId,
    String? folderName,
    int? folderColorValue,
  }) {
    return HadithBookmarkDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      bookmarks: bookmarks ?? this.bookmarks,
      hadiths: hadiths ?? this.hadiths,
      folderId: folderId ?? this.folderId,
      folderName: folderName ?? this.folderName,
      folderColorValue: folderColorValue ?? this.folderColorValue,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    bookmarks,
    hadiths,
    folderId,
    folderName,
    folderColorValue,
  ];
}
