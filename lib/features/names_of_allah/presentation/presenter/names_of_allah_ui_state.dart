import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';

enum ViewMode { list, grid }

class NamesOfAllahUiState extends BaseUiState {
  final List<AllahNameEntity> names;
  final ViewMode viewMode;

  const NamesOfAllahUiState({
    super.isLoading = false,
    super.userMessage,
    this.names = const [],
    this.viewMode = ViewMode.list,
  });

  factory NamesOfAllahUiState.initial() =>
      const NamesOfAllahUiState(isLoading: true);

  @override
  NamesOfAllahUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<AllahNameEntity>? names,
    ViewMode? viewMode,
  }) {
    return NamesOfAllahUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      names: names ?? this.names,
      viewMode: viewMode ?? this.viewMode,
    );
  }

  @override
  List<Object?> get props => [isLoading, userMessage, names, viewMode];
}
