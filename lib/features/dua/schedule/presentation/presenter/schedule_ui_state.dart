import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/schedule/domain/entities/schedule_plan_entity.dart';

class ScheduleUiState extends BaseUiState with EquatableMixin {
  final List<SchedulePlanEntity> plans;
  final Set<int> selectedPlanIds;
  final String searchQuery;
  final bool isCreatingPlan;
  final bool isDeletingPlan;

  const ScheduleUiState({
    super.isLoading = false,
    super.userMessage,
    this.plans = const [],
    this.selectedPlanIds = const {},
    this.searchQuery = '',
    this.isCreatingPlan = false,
    this.isDeletingPlan = false,
  });

  factory ScheduleUiState.initial() => const ScheduleUiState();

  List<SchedulePlanEntity> get filteredPlans {
    if (searchQuery.isEmpty) return plans;
    final query = searchQuery.toLowerCase();
    return plans
        .where((plan) => plan.planName.toLowerCase().contains(query))
        .toList();
  }

  @override
  ScheduleUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<SchedulePlanEntity>? plans,
    Set<int>? selectedPlanIds,
    String? searchQuery,
    bool? isCreatingPlan,
    bool? isDeletingPlan,
  }) {
    return ScheduleUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      plans: plans ?? this.plans,
      selectedPlanIds: selectedPlanIds ?? this.selectedPlanIds,
      searchQuery: searchQuery ?? this.searchQuery,
      isCreatingPlan: isCreatingPlan ?? this.isCreatingPlan,
      isDeletingPlan: isDeletingPlan ?? this.isDeletingPlan,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    plans,
    selectedPlanIds,
    searchQuery,
    isCreatingPlan,
    isDeletingPlan,
  ];
}
