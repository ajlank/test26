import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';

class SchedulePlanDetailsUiState extends BaseUiState with EquatableMixin {
  final List<DuaEntity> scheduledDuas;
  final bool hasError;
  final String formattedPlanTime;

  const SchedulePlanDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.scheduledDuas = const [],
    this.hasError = false,
    this.formattedPlanTime = '',
  });

  factory SchedulePlanDetailsUiState.empty() =>
      const SchedulePlanDetailsUiState();

  factory SchedulePlanDetailsUiState.loading() =>
      const SchedulePlanDetailsUiState(isLoading: true);

  @override
  SchedulePlanDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<DuaEntity>? scheduledDuas,
    bool? hasError,
    String? formattedPlanTime,
  }) {
    return SchedulePlanDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      scheduledDuas: scheduledDuas ?? this.scheduledDuas,
      hasError: hasError ?? this.hasError,
      formattedPlanTime: formattedPlanTime ?? this.formattedPlanTime,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    scheduledDuas,
    hasError,
    formattedPlanTime,
  ];
}
