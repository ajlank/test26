import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';

class DailyHadithUiState extends BaseUiState {
  final HadithDetailEntity? currentHadith;

  const DailyHadithUiState({
    super.isLoading = false,
    super.userMessage,
    this.currentHadith,
  });

  factory DailyHadithUiState.initial() {
    return const DailyHadithUiState(isLoading: true);
  }

  @override
  DailyHadithUiState copyWith({
    bool? isLoading,
    String? userMessage,
    HadithDetailEntity? currentHadith,
  }) {
    return DailyHadithUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentHadith: currentHadith ?? this.currentHadith,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage, currentHadith];
}
