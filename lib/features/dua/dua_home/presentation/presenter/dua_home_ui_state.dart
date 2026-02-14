import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_last_read_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';

enum DuaRuqyahTabType { dua, ruqyah }

class DuaHomeUiState extends BaseUiState {
  final int selectedTabIndex;
  final DuaRuqyahTabType selectedDuaRuqyahTab;
  final List<CategoryEntity> duaCategories;
  final List<CategoryEntity> allDuaCategories;
  final List<RuqyahCategoryEntity> ruqyahCategories;
  final List<RuqyahCategoryEntity> allRuqyahCategories;
  final DuaLastReadEntity? lastRead;

  const DuaHomeUiState({
    super.isLoading = false,
    super.userMessage,
    this.selectedTabIndex = 0,
    this.selectedDuaRuqyahTab = DuaRuqyahTabType.dua,
    this.duaCategories = const [],
    this.allDuaCategories = const [],
    this.ruqyahCategories = const [],
    this.allRuqyahCategories = const [],
    this.lastRead,
  });

  /// Factory for initial state
  factory DuaHomeUiState.initial() {
    return const DuaHomeUiState(isLoading: true);
  }

  bool get hasLastRead => lastRead != null;

  @override
  DuaHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? selectedTabIndex,
    DuaRuqyahTabType? selectedDuaRuqyahTab,
    List<CategoryEntity>? duaCategories,
    List<CategoryEntity>? allDuaCategories,
    List<RuqyahCategoryEntity>? ruqyahCategories,
    List<RuqyahCategoryEntity>? allRuqyahCategories,
    DuaLastReadEntity? lastRead,
  }) {
    return DuaHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedDuaRuqyahTab: selectedDuaRuqyahTab ?? this.selectedDuaRuqyahTab,
      duaCategories: duaCategories ?? this.duaCategories,
      allDuaCategories: allDuaCategories ?? this.allDuaCategories,
      ruqyahCategories: ruqyahCategories ?? this.ruqyahCategories,
      allRuqyahCategories: allRuqyahCategories ?? this.allRuqyahCategories,
      lastRead: lastRead ?? this.lastRead,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedTabIndex,
    selectedDuaRuqyahTab,
    duaCategories,
    allDuaCategories,
    ruqyahCategories,
    allRuqyahCategories,
    lastRead,
  ];
}
