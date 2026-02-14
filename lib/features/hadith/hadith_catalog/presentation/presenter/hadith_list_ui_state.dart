import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_book_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_chapter_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_section_entity.dart';

class HadithListUiState extends BaseUiState {
  final HadithBookEntity? book;
  final HadithChapterEntity? chapter;
  final HadithSectionEntity? section;
  final List<HadithDetailEntity> hadiths;

  /// List of hadith-section pairs for displaying hadiths with section headers
  final List<(HadithSectionEntity, HadithDetailEntity)> hadithSectionPairs;
  final int currentIndex;
  final bool isSettingsOpen;

  /// Current slide index for PageView (slide mode)
  final int currentSlideIndex;

  /// Whether to show the slider overlay (when dragging scrollbar)
  final bool showSliderOverlay;

  /// Currently viewed hadith in the slider (for overlay display)
  final HadithDetailEntity? currentlyViewedSliderHadith;

  const HadithListUiState({
    super.isLoading = false,
    super.userMessage,
    this.book,
    this.chapter,
    this.section,
    this.hadiths = const [],
    this.hadithSectionPairs = const [],
    this.currentIndex = 0,
    this.isSettingsOpen = false,
    this.currentSlideIndex = 0,
    this.showSliderOverlay = false,
    this.currentlyViewedSliderHadith,
  });

  factory HadithListUiState.initial() {
    return const HadithListUiState(isLoading: true);
  }

  @override
  HadithListUiState copyWith({
    bool? isLoading,
    String? userMessage,
    HadithBookEntity? book,
    HadithChapterEntity? chapter,
    HadithSectionEntity? section,
    List<HadithDetailEntity>? hadiths,
    List<(HadithSectionEntity, HadithDetailEntity)>? hadithSectionPairs,
    int? currentIndex,
    bool? isSettingsOpen,
    int? currentSlideIndex,
    bool? showSliderOverlay,
    HadithDetailEntity? currentlyViewedSliderHadith,
  }) {
    return HadithListUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      book: book ?? this.book,
      chapter: chapter ?? this.chapter,
      section: section ?? this.section,
      hadiths: hadiths ?? this.hadiths,
      hadithSectionPairs: hadithSectionPairs ?? this.hadithSectionPairs,
      currentIndex: currentIndex ?? this.currentIndex,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
      currentSlideIndex: currentSlideIndex ?? this.currentSlideIndex,
      showSliderOverlay: showSliderOverlay ?? this.showSliderOverlay,
      currentlyViewedSliderHadith:
          currentlyViewedSliderHadith ?? this.currentlyViewedSliderHadith,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    book,
    chapter,
    section,
    hadiths,
    hadithSectionPairs,
    currentIndex,
    isSettingsOpen,
    currentSlideIndex,
    showSliderOverlay,
    currentlyViewedSliderHadith,
  ];
}
