import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';

class HadithSectionsUiState extends BaseUiState {
  final HadithBookEntity? book;
  final HadithChapterEntity? chapter;
  final List<HadithSectionEntity> sections;
  final List<HadithSectionEntity> filteredSections;
  final String searchQuery;
  final bool isNavigating;

  const HadithSectionsUiState({
    super.isLoading = false,
    super.userMessage,
    this.book,
    this.chapter,
    this.sections = const [],
    this.filteredSections = const [],
    this.searchQuery = '',
    this.isNavigating = false,
  });

  factory HadithSectionsUiState.initial() {
    return const HadithSectionsUiState(isLoading: true);
  }

  @override
  HadithSectionsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    HadithBookEntity? book,
    HadithChapterEntity? chapter,
    List<HadithSectionEntity>? sections,
    List<HadithSectionEntity>? filteredSections,
    String? searchQuery,
    bool? isNavigating,
  }) {
    return HadithSectionsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      book: book ?? this.book,
      chapter: chapter ?? this.chapter,
      sections: sections ?? this.sections,
      filteredSections: filteredSections ?? this.filteredSections,
      searchQuery: searchQuery ?? this.searchQuery,
      isNavigating: isNavigating ?? this.isNavigating,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    book,
    chapter,
    sections,
    filteredSections,
    searchQuery,
    isNavigating,
  ];
}
