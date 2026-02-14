import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_ui_state.dart';

/// UI state for Ruqyah Details page
class RuqyahDetailsUiState extends BaseUiState {
  /// All ruqyah instants for the current category
  final List<RuqyahInstantEntity> instants;

  /// All ruqyah details (topics) for the current category
  final List<RuqyahDetailEntity> details;

  /// Subcategories for the current category
  final List<RuqyahSubcategoryEntity> subcategories;

  /// Currently selected subcategory ID
  final int? selectedSubcategoryId;

  /// Currently selected topic ID
  final int? selectedTopicId;

  /// IDs for reloading data
  final int? categoryId;

  /// Current page index in PageView
  final int currentPageIndex;

  /// Whether settings panel is open
  final bool isSettingsOpen;

  /// Error state
  final RuqyahErrorState? errorState;

  const RuqyahDetailsUiState({
    required super.isLoading,
    super.userMessage,
    this.instants = const [],
    this.details = const [],
    this.subcategories = const [],
    this.selectedSubcategoryId,
    this.selectedTopicId,
    this.currentPageIndex = 0,
    this.isSettingsOpen = false,
    this.errorState,
    this.categoryId,
  });

  factory RuqyahDetailsUiState.initial() {
    return const RuqyahDetailsUiState(isLoading: false, categoryId: null);
  }

  /// Check if there's content to display
  bool get hasContent => instants.isNotEmpty || details.isNotEmpty;

  @override
  RuqyahDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<RuqyahInstantEntity>? instants,
    List<RuqyahDetailEntity>? details,
    List<RuqyahSubcategoryEntity>? subcategories,
    int? selectedSubcategoryId,
    int? selectedTopicId,
    int? currentPageIndex,
    bool? isSettingsOpen,
    RuqyahErrorState? errorState,
    int? categoryId,
    bool clearError = false,
  }) {
    return RuqyahDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      instants: instants ?? this.instants,
      details: details ?? this.details,
      subcategories: subcategories ?? this.subcategories,
      selectedSubcategoryId:
          selectedSubcategoryId ?? this.selectedSubcategoryId,
      selectedTopicId: selectedTopicId ?? this.selectedTopicId,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
      errorState: clearError ? null : (errorState ?? this.errorState),
      categoryId: categoryId ?? this.categoryId,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    instants,
    details,
    subcategories,
    selectedSubcategoryId,
    selectedTopicId,
    currentPageIndex,
    isSettingsOpen,
    errorState,
    categoryId,
  ];
}
