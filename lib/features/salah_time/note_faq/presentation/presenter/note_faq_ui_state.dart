import 'package:one_ummah/core/base/base_ui_state.dart';

/// Model representing a single FAQ item with number and title
class NoteFaqItemModel {
  final int id;
  final String title;

  const NoteFaqItemModel({required this.id, required this.title});
}

class NoteFaqUiState extends BaseUiState {
  const NoteFaqUiState({super.isLoading = false, super.userMessage});

  factory NoteFaqUiState.initial() {
    return const NoteFaqUiState();
  }

  @override
  NoteFaqUiState copyWith({bool? isLoading, String? userMessage}) {
    return NoteFaqUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage];
}
