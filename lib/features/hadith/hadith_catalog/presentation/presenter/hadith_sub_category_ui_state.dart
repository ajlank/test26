import 'package:one_ummah/core/base/base_ui_state.dart';

// Mock model classes for UI-only implementation
class SubCategoryModel {
  final int id;
  final String name;
  final int hadithCount;
  final int? hadithDetailsSubCategoryId;

  const SubCategoryModel({
    required this.id,
    required this.name,
    required this.hadithCount,
    this.hadithDetailsSubCategoryId,
  });
}

class HadithModel {
  final int id;
  final String name;
  final int subCategoryId;
  final int? hadithId;
  final int? hadithDetailsSubCategoryId;

  const HadithModel({
    required this.id,
    required this.name,
    required this.subCategoryId,
    this.hadithId,
    this.hadithDetailsSubCategoryId,
  });
}

/// Immutable UI state for Hadith Sub Category feature
class HadithSubCategoryUiState extends BaseUiState {
  const HadithSubCategoryUiState({super.isLoading = false, super.userMessage});

  /// Factory for initial state
  factory HadithSubCategoryUiState.initial() {
    return const HadithSubCategoryUiState(isLoading: false);
  }

  /// Copy with method for immutable state updates
  @override
  HadithSubCategoryUiState copyWith({bool? isLoading, String? userMessage}) {
    return HadithSubCategoryUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage];
}
