import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// Types of content that can be rendered in the Dua Details screen.
enum DuaDetailsContentType { dua, ruqyah }

/// View mode for displaying duas
enum ViewMode { list, slide }

/// UI State for Dua Details screen
/// Immutable state class following MVP architecture
/// Contains ONLY reactive/dynamic properties - NO demo data
class DuaDetailsUiState extends BaseUiState {
  final int? scrollToIndex;
  final int? currentVisibleDuaId;
  final DuaDetailsContentType contentType;

  /// Slider overlay properties for Slide View
  final bool showSliderOverlay;
  final DuaEntity? currentlyViewedSliderDua;
  final int currentSlideIndex;

  /// Whether the settings drawer is open
  final bool isSettingsOpen;

  /// Bookmark status tracking - maps dua ID to list of folder IDs
  final Map<int, List<int>> duaBookmarkStatus;

  /// Current horizontal index (for slide view)
  final int currentHorizontalIndex;

  /// Current vertical dua ID (for list view scrolling)
  final int? currentVerticalDuaId;

  /// Whether to show horizontal slider overlay
  final bool showHorizontalSliderOverlay;

  /// Initial dua ID to scroll to when page loads
  final int? initialDuaId;

  /// IDs for reloading data
  final int? categoryId;
  final int? subcategoryId;

  const DuaDetailsUiState({
    required super.isLoading,
    super.userMessage,
    this.scrollToIndex,
    this.currentVisibleDuaId,
    this.contentType = DuaDetailsContentType.dua,
    this.showSliderOverlay = false,
    this.currentlyViewedSliderDua,
    this.currentSlideIndex = 0,
    this.isSettingsOpen = false,
    this.duaBookmarkStatus = const {},
    this.currentHorizontalIndex = 0,
    this.currentVerticalDuaId,
    this.showHorizontalSliderOverlay = false,
    this.initialDuaId,
    this.categoryId,
    this.subcategoryId,
  });

  factory DuaDetailsUiState.initial() {
    return const DuaDetailsUiState(
      isLoading: false,
      userMessage: null,
      scrollToIndex: null,
      currentVisibleDuaId: null,
      contentType: DuaDetailsContentType.dua,
      showSliderOverlay: false,
      currentlyViewedSliderDua: null,
      currentSlideIndex: 0,
      isSettingsOpen: false,
      duaBookmarkStatus: {},
      currentHorizontalIndex: 0,
      currentVerticalDuaId: null,
      showHorizontalSliderOverlay: false,
      initialDuaId: null,
      categoryId: null,
      subcategoryId: null,
    );
  }

  /// Check if a dua is bookmarked
  bool isDuaBookmarked(int duaId) {
    return duaBookmarkStatus[duaId]?.isNotEmpty == true;
  }

  /// Get bookmark folder count for a dua
  int getBookmarkFolderCount(int duaId) {
    return duaBookmarkStatus[duaId]?.length ?? 0;
  }

  @override
  DuaDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? scrollToIndex,
    int? currentVisibleDuaId,
    DuaDetailsContentType? contentType,
    bool? showSliderOverlay,
    DuaEntity? currentlyViewedSliderDua,
    int? currentSlideIndex,
    bool? isSettingsOpen,
    Map<int, List<int>>? duaBookmarkStatus,
    int? currentHorizontalIndex,
    int? currentVerticalDuaId,
    bool? showHorizontalSliderOverlay,
    int? initialDuaId,
    int? categoryId,
    int? subcategoryId,
  }) {
    return DuaDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      scrollToIndex: scrollToIndex ?? this.scrollToIndex,
      currentVisibleDuaId: currentVisibleDuaId ?? this.currentVisibleDuaId,
      contentType: contentType ?? this.contentType,
      showSliderOverlay: showSliderOverlay ?? this.showSliderOverlay,
      currentlyViewedSliderDua:
          currentlyViewedSliderDua ?? this.currentlyViewedSliderDua,
      currentSlideIndex: currentSlideIndex ?? this.currentSlideIndex,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
      duaBookmarkStatus: duaBookmarkStatus ?? this.duaBookmarkStatus,
      currentHorizontalIndex:
          currentHorizontalIndex ?? this.currentHorizontalIndex,
      currentVerticalDuaId: currentVerticalDuaId ?? this.currentVerticalDuaId,
      showHorizontalSliderOverlay:
          showHorizontalSliderOverlay ?? this.showHorizontalSliderOverlay,
      initialDuaId: initialDuaId ?? this.initialDuaId,
      categoryId: categoryId ?? this.categoryId,
      subcategoryId: subcategoryId ?? this.subcategoryId,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    scrollToIndex,
    currentVisibleDuaId,
    contentType,
    showSliderOverlay,
    currentlyViewedSliderDua,
    currentSlideIndex,
    isSettingsOpen,
    duaBookmarkStatus,
    currentHorizontalIndex,
    currentVerticalDuaId,
    showHorizontalSliderOverlay,
    initialDuaId,
    categoryId,
    subcategoryId,
  ];
}
