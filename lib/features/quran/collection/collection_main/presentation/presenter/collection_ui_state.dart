import 'package:one_ummah/core/base/base_ui_state.dart';

/// Enum for sort options
enum SortOptionType { name, createdDate, updatedDate }

/// Enum for tab selection
enum CollectionTabType { bookmark, pin, note }

/// Immutable UI state for Collection page
class CollectionUiState extends BaseUiState {
  /// Selected tab index (0: Bookmark, 1: Pin, 2: Note)
  final int selectedTabIndex;

  /// Selected tab type
  final CollectionTabType selectedTab;

  /// Current search query
  final String searchQuery;

  /// Selected sort option
  final SortOptionType selectedSortOption;

  /// Whether sync notice should be visible
  final bool showSyncNotice;

  /// Whether user is authenticated
  final bool isAuthenticated;

  const CollectionUiState({
    super.isLoading = false,
    super.userMessage,
    this.selectedTabIndex = 0,
    this.selectedTab = CollectionTabType.bookmark,
    this.searchQuery = '',
    this.selectedSortOption = SortOptionType.name,
    this.showSyncNotice = true,
    this.isAuthenticated = false,
  });

  /// Factory for initial state
  factory CollectionUiState.initial() {
    return const CollectionUiState(
      isLoading: false,
      selectedTabIndex: 0,
      selectedTab: CollectionTabType.bookmark,
      searchQuery: '',
      selectedSortOption: SortOptionType.name,
      showSyncNotice: true,
      isAuthenticated: false,
    );
  }

  @override
  CollectionUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? selectedTabIndex,
    CollectionTabType? selectedTab,
    String? searchQuery,
    SortOptionType? selectedSortOption,
    bool? showSyncNotice,
    bool? isAuthenticated,
  }) {
    return CollectionUiState(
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
