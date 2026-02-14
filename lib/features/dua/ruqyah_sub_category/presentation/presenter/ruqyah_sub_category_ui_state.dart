import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';

/// Error context for Ruqyah errors
enum RuqyahErrorContext {
  loadingSubcategories,
  loadingDetails,
  loadingInstants,
  search,
  unknown,
}

/// Error state for Ruqyah feature
class RuqyahErrorState {
  final RuqyahErrorContext errorContext;
  final String localizedMessage;
  final String? helpMessage;
  final bool canRetry;
  final int retryAttempt;
  final int maxRetryAttempts;

  const RuqyahErrorState({
    required this.errorContext,
    required this.localizedMessage,
    this.helpMessage,
    this.canRetry = true,
    this.retryAttempt = 0,
    this.maxRetryAttempts = 3,
  });

  bool get isRetrying => retryAttempt > 0;
  bool get hasExceededMaxRetries => retryAttempt >= maxRetryAttempts;
}

/// Immutable UI state for Ruqyah Sub Category feature
class RuqyahSubCategoryUiState extends BaseUiState {
  /// All subcategories for the current category
  final List<RuqyahSubcategoryEntity> subcategories;

  /// Filtered subcategories based on search query
  final List<RuqyahSubcategoryEntity> filteredSubcategories;

  /// Currently selected category ID
  final int? selectedCategoryId;

  /// Currently selected subcategory ID
  final int? selectedSubcategoryId;

  /// All loaded ruqyah details (for topics)
  final List<DuaEntity> allRuqyahDetails;

  /// Expanded subcategory IDs (topics)
  final Set<int> expandedTopics;

  /// Loading topic IDs
  final Set<int> loadingTopics;

  /// Legacy: expanded subcategory IDs
  final Set<int> expandedSubCategoryIds;

  /// Legacy: loading subcategory IDs
  final Set<int> loadingSubCategoryIds;

  /// Cached duas per subcategory (matches dua-flutter-v4 subcategoryDuas)
  final Map<int, List<DuaEntity>> subcategoryDuas;

  /// Current search query
  final String searchQuery;

  /// Error state
  final RuqyahErrorState? errorState;

  const RuqyahSubCategoryUiState({
    required super.isLoading,
    super.userMessage,
    this.subcategories = const [],
    this.filteredSubcategories = const [],
    this.selectedCategoryId,
    this.selectedSubcategoryId,
    this.allRuqyahDetails = const [],
    this.expandedTopics = const {},
    this.loadingTopics = const {},
    this.expandedSubCategoryIds = const {},
    this.loadingSubCategoryIds = const {},
    this.subcategoryDuas = const {},
    this.searchQuery = '',
    this.errorState,
  });

  /// Factory for initial state
  factory RuqyahSubCategoryUiState.initial() {
    return const RuqyahSubCategoryUiState(isLoading: false);
  }

  /// Check if search has results
  bool get hasSearchQuery => searchQuery.isNotEmpty;

  /// Check if search result is empty
  bool get isSearchResultEmpty =>
      hasSearchQuery && filteredSubcategories.isEmpty;

  /// Copy with method for immutable state updates
  @override
  RuqyahSubCategoryUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<RuqyahSubcategoryEntity>? subcategories,
    List<RuqyahSubcategoryEntity>? filteredSubcategories,
    int? selectedCategoryId,
    int? selectedSubcategoryId,
    List<DuaEntity>? allRuqyahDetails,
    Set<int>? expandedTopics,
    Set<int>? loadingTopics,
    Set<int>? expandedSubCategoryIds,
    Set<int>? loadingSubCategoryIds,
    Map<int, List<DuaEntity>>? subcategoryDuas,
    String? searchQuery,
    RuqyahErrorState? errorState,
    bool clearError = false,
  }) {
    return RuqyahSubCategoryUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      subcategories: subcategories ?? this.subcategories,
      filteredSubcategories:
          filteredSubcategories ?? this.filteredSubcategories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      selectedSubcategoryId:
          selectedSubcategoryId ?? this.selectedSubcategoryId,
      allRuqyahDetails: allRuqyahDetails ?? this.allRuqyahDetails,
      expandedTopics: expandedTopics ?? this.expandedTopics,
      loadingTopics: loadingTopics ?? this.loadingTopics,
      expandedSubCategoryIds:
          expandedSubCategoryIds ?? this.expandedSubCategoryIds,
      loadingSubCategoryIds:
          loadingSubCategoryIds ?? this.loadingSubCategoryIds,
      subcategoryDuas: subcategoryDuas ?? this.subcategoryDuas,
      searchQuery: searchQuery ?? this.searchQuery,
      errorState: clearError ? null : (errorState ?? this.errorState),
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    subcategories,
    filteredSubcategories,
    selectedCategoryId,
    selectedSubcategoryId,
    allRuqyahDetails,
    expandedTopics,
    loadingTopics,
    expandedSubCategoryIds,
    loadingSubCategoryIds,
    subcategoryDuas,
    searchQuery,
    errorState,
  ];
}
