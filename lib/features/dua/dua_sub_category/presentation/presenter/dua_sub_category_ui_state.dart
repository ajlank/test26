import 'package:one_ummah/core/base/base_ui_state.dart';

/// Immutable UI state for Dua Sub Category feature
class DuaSubCategoryUiState extends BaseUiState {
  final Set<int> expandedSubCategoryIds;
  final Set<int> loadingSubCategoryIds;
  final String searchQuery;

  const DuaSubCategoryUiState({
    required super.isLoading,
    super.userMessage,
    this.expandedSubCategoryIds = const {},
    this.loadingSubCategoryIds = const {},
    this.searchQuery = '',
  });

  /// Factory for initial state
  factory DuaSubCategoryUiState.initial() {
    return const DuaSubCategoryUiState(isLoading: false);
  }

  /// Copy with method for immutable state updates
  @override
  DuaSubCategoryUiState copyWith({
    bool? isLoading,
    String? userMessage,
    Set<int>? expandedSubCategoryIds,
    Set<int>? loadingSubCategoryIds,
    String? searchQuery,
  }) {
    return DuaSubCategoryUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      expandedSubCategoryIds:
          expandedSubCategoryIds ?? this.expandedSubCategoryIds,
      loadingSubCategoryIds:
          loadingSubCategoryIds ?? this.loadingSubCategoryIds,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    expandedSubCategoryIds,
    loadingSubCategoryIds,
    searchQuery,
  ];
}
