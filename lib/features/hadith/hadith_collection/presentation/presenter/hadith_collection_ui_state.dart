import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/shared/domain/enums/hadith_sort_option.dart';

/// Enum for tab selection
enum HadithCollectionTabType { bookmark, pin }

/// Immutable UI state for Hadith Collection page
class HadithCollectionUiState extends BaseUiState {
  /// Selected tab index (0: Bookmark, 1: Pin)
  final int selectedTabIndex;

  /// Selected tab type
  final HadithCollectionTabType selectedTab;

  /// Current search query
  final String searchQuery;

  /// Selected sort option
  final HadithSortOptionType selectedSortOption;

  /// Whether sync notice should be visible
  final bool showSyncNotice;

  /// Whether user is authenticated
  final bool isAuthenticated;

  const HadithCollectionUiState({
    super.isLoading = false,
    super.userMessage,
    this.selectedTabIndex = 0,
    this.selectedTab = HadithCollectionTabType.bookmark,
    this.searchQuery = '',
    this.selectedSortOption = HadithSortOptionType.name,
    this.showSyncNotice = true,
    this.isAuthenticated = false,
  });

  /// Factory for initial state
  factory HadithCollectionUiState.initial() {
    return const HadithCollectionUiState(
      isLoading: false,
      selectedTabIndex: 0,
      selectedTab: HadithCollectionTabType.bookmark,
      searchQuery: '',
      selectedSortOption: HadithSortOptionType.name,
      showSyncNotice: true,
      isAuthenticated: false,
    );
  }

  @override
  HadithCollectionUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? selectedTabIndex,
    HadithCollectionTabType? selectedTab,
    String? searchQuery,
    HadithSortOptionType? selectedSortOption,
    bool? showSyncNotice,
    bool? isAuthenticated,
  }) {
    return HadithCollectionUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedTab: selectedTab ?? this.selectedTab,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedSortOption: selectedSortOption ?? this.selectedSortOption,
      showSyncNotice: showSyncNotice ?? this.showSyncNotice,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedTabIndex,
    selectedTab,
    searchQuery,
    selectedSortOption,
    showSyncNotice,
    isAuthenticated,
  ];
}
