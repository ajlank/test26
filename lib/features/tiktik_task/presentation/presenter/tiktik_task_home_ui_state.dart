import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/core/config/app_color.dart';

enum TaskViewMode { grid, list }

/// Unified UI State for Tiktik Task feature
/// Handles both Home and Create Task screens
/// Immutable state class following MVP architecture
class TiktikTaskHomeUiState extends BaseUiState {
  /// Home screen state
  final TaskViewMode currentViewMode;
  final bool isAnimating;
  final int animationGeneration;

  /// Create task screen state
  final String taskTitle;
  final String taskDetails;
  final Color selectedColor;

  const TiktikTaskHomeUiState({
    super.isLoading = false,
    super.userMessage,
    // Home screen
    this.currentViewMode = TaskViewMode.grid,
    this.isAnimating = false,
    this.animationGeneration = 0,
    // Create task
    this.taskTitle = '',
    this.taskDetails = '',
    this.selectedColor = AppColor.taskCardYellow,
  });

  /// Create initial state
  factory TiktikTaskHomeUiState.initial() {
    return const TiktikTaskHomeUiState(
      isLoading: false,
      currentViewMode: TaskViewMode.grid,
      isAnimating: false,
      animationGeneration: 0,
      taskTitle: '',
      taskDetails: '',
      selectedColor: AppColor.taskCardYellow,
    );
  }

  /// Create a copy with modified fields
  @override
  TiktikTaskHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    // Home screen
    TaskViewMode? currentViewMode,
    bool? isAnimating,
    int? animationGeneration,
    // Create task
    String? taskTitle,
    String? taskDetails,
    Color? selectedColor,
  }) {
    return TiktikTaskHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentViewMode: currentViewMode ?? this.currentViewMode,
      isAnimating: isAnimating ?? this.isAnimating,
      animationGeneration: animationGeneration ?? this.animationGeneration,
      taskTitle: taskTitle ?? this.taskTitle,
      taskDetails: taskDetails ?? this.taskDetails,
      selectedColor: selectedColor ?? this.selectedColor,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    currentViewMode,
    isAnimating,
    animationGeneration,
    taskTitle,
    taskDetails,
    selectedColor,
  ];
}
