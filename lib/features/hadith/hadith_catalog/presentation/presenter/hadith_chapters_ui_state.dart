import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';

class HadithChaptersUiState extends BaseUiState {
  final HadithBookEntity? book;
  final List<HadithChapterEntity> chapters;
  final List<HadithChapterEntity> filteredChapters;
  final String searchQuery;
  final bool isNavigating;
  final bool requiresDownload;

  const HadithChaptersUiState({
    super.isLoading = false,
    super.userMessage,
    this.book,
    this.chapters = const [],
    this.filteredChapters = const [],
    this.searchQuery = '',
    this.isNavigating = false,
    this.requiresDownload = false,
  });

  factory HadithChaptersUiState.initial() {
    return const HadithChaptersUiState(isLoading: true);
  }

  @override
  HadithChaptersUiState copyWith({
    bool? isLoading,
    String? userMessage,
    HadithBookEntity? book,
    List<HadithChapterEntity>? chapters,
    List<HadithChapterEntity>? filteredChapters,
    String? searchQuery,
    bool? isNavigating,
    bool? requiresDownload,
  }) {
    return HadithChaptersUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      book: book ?? this.book,
      chapters: chapters ?? this.chapters,
      filteredChapters: filteredChapters ?? this.filteredChapters,
      searchQuery: searchQuery ?? this.searchQuery,
      isNavigating: isNavigating ?? this.isNavigating,
      requiresDownload: requiresDownload ?? this.requiresDownload,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    book,
    chapters,
    filteredChapters,
    searchQuery,
    isNavigating,
    requiresDownload,
  ];
}
