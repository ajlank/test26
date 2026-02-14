import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/masayel/masayel_home/domain/entities/masayel_entity.dart';

/// UI State for Masayel Details screen
class MasayelDetailsUiState extends BaseUiState {
  // 1. Properties (all final)
  final MasayelEntity? currentMasayel;
  final bool isBookmarked;
  final double fontSize;
  final String questionHtml;
  final String answerHtml;

  // 2. Constructor (const, with super for base properties)
  const MasayelDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.currentMasayel,
    this.isBookmarked = false,
    this.fontSize = 16.0,
    this.questionHtml = '',
    this.answerHtml = '',
  });

  // 3. Factory constructor for initial state
  factory MasayelDetailsUiState.initial() {
    return const MasayelDetailsUiState(
      isLoading: false,
      userMessage: null,
      currentMasayel: null,
      isBookmarked: false,
      fontSize: 16.0,
      questionHtml: '',
      answerHtml: '',
    );
  }

  // 4. copyWith method
  @override
  MasayelDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    MasayelEntity? currentMasayel,
    bool? isBookmarked,
    double? fontSize,
    String? questionHtml,
    String? answerHtml,
  }) {
    return MasayelDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      currentMasayel: currentMasayel ?? this.currentMasayel,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      fontSize: fontSize ?? this.fontSize,
      questionHtml: questionHtml ?? this.questionHtml,
      answerHtml: answerHtml ?? this.answerHtml,
    );
  }

  // 5. Equatable props
  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    currentMasayel,
    isBookmarked,
    fontSize,
    questionHtml,
    answerHtml,
  ];
}
