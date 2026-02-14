import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

/// UI State for Daily Dua screen
/// Immutable state class following MVP architecture
class DailyDuaUiState extends BaseUiState {
  final DuaEntity? currentDua;

  const DailyDuaUiState({
    required super.isLoading,
    super.userMessage,
    this.currentDua,
  });

  /// Create initial state
  factory DailyDuaUiState.initial() {
    return const DailyDuaUiState(isLoading: true, userMessage: '');
  }

  /// Create a copy with modified fields
  @override
  DailyDuaUiState copyWith({
    bool? isLoading,
    String? userMessage,
    DuaEntity? currentDua,
  }) {
    return DailyDuaUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentDua: currentDua ?? this.currentDua,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage, currentDua];
}
