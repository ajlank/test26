import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';

/// Types of content that can be rendered in the Hadith Details screen.
enum HadithDetailsContentType { hadith, ruqyah }

/// UI State for Hadith Details screen
/// Immutable state class following MVP architecture
class HadithDetailsUiState extends BaseUiState {
  final int? scrollToIndex;
  final int? currentVisibleHadithId;
  final HadithDetailsContentType contentType;

  /// Slider overlay properties for Slide View
  final bool showSliderOverlay;
  final HadithEntity? currentlyViewedSliderHadith;
  final int currentSlideIndex;

  /// Whether the settings drawer is open
  final bool isSettingsOpen;

  const HadithDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.scrollToIndex,
    this.currentVisibleHadithId,
    this.contentType = HadithDetailsContentType.hadith,
    this.showSliderOverlay = false,
    this.currentlyViewedSliderHadith,
    this.currentSlideIndex = 0,
    this.isSettingsOpen = false,
  });

  /// Create empty/initial state
  factory HadithDetailsUiState.initial() {
    return const HadithDetailsUiState(isLoading: false);
  }

  /// Create a copy with modified fields
  @override
  HadithDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? scrollToIndex,
    int? currentVisibleHadithId,
    HadithDetailsContentType? contentType,
    bool? showSliderOverlay,
    HadithEntity? currentlyViewedSliderHadith,
    int? currentSlideIndex,
    bool? isSettingsOpen,
  }) {
    return HadithDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      scrollToIndex: scrollToIndex ?? this.scrollToIndex,
      currentVisibleHadithId:
          currentVisibleHadithId ?? this.currentVisibleHadithId,
      contentType: contentType ?? this.contentType,
      showSliderOverlay: showSliderOverlay ?? this.showSliderOverlay,
      currentlyViewedSliderHadith:
          currentlyViewedSliderHadith ?? this.currentlyViewedSliderHadith,
      currentSlideIndex: currentSlideIndex ?? this.currentSlideIndex,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    scrollToIndex,
    currentVisibleHadithId,
    contentType,
    showSliderOverlay,
    currentlyViewedSliderHadith,
    currentSlideIndex,
    isSettingsOpen,
  ];
}
