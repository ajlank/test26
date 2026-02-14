import 'package:one_ummah/core/base/base_ui_state.dart';

class DemoHomeUiState extends BaseUiState {
  const DemoHomeUiState({super.isLoading, super.userMessage});

  @override
  DemoHomeUiState copyWith({bool? isLoading, String? userMessage}) {
    return DemoHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage];
}
