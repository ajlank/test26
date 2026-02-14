import 'package:one_ummah/core/base/base_ui_state.dart';

class NoteFaqDetailsUiState extends BaseUiState {
  final String questionHtml;
  final String answerHtml;
  final double fontSize;

  const NoteFaqDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.questionHtml = '',
    this.answerHtml = '',
    this.fontSize = 16.0,
  });

  factory NoteFaqDetailsUiState.initial() {
    return const NoteFaqDetailsUiState();
  }

  @override
  NoteFaqDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    String? questionHtml,
    String? answerHtml,
    double? fontSize,
  }) {
    return NoteFaqDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      questionHtml: questionHtml ?? this.questionHtml,
      answerHtml: answerHtml ?? this.answerHtml,
      fontSize: fontSize ?? this.fontSize,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    questionHtml,
    answerHtml,
    fontSize,
  ];
}
