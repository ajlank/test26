import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';

/// UI State for Daily Ayah screen
/// Immutable state class following MVP architecture
class DailyAyahUiState extends BaseUiState {
  /// The current daily ayah being displayed
  final AyahEntity? currentAyah;

  const DailyAyahUiState({
    super.isLoading = false,
    super.userMessage,
    this.currentAyah,
  });

  /// Create initial state with loading true
  factory DailyAyahUiState.initial() {
    return const DailyAyahUiState(isLoading: true);
  }

  /// Create a copy with modified fields
  @override
  DailyAyahUiState copyWith({
    bool? isLoading,
    String? userMessage,
    AyahEntity? currentAyah,
  }) {
    return DailyAyahUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentAyah: currentAyah ?? this.currentAyah,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage, currentAyah];
}
