import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';

/// UI state for reciter selection
class ReciterUIState extends BaseUiState {
  final List<ReciterEntity> allReciters;
  final List<ReciterEntity> filteredReciters;
  final ReciterEntity selectedReciter;
  final String searchQuery;
  final Map<int, int> downloadCounts; // reciterId -> downloaded surah count
  final String? errorMessage;

  const ReciterUIState({
    super.isLoading = false,
    super.userMessage,
    this.allReciters = const [],
    this.filteredReciters = const [],
    required this.selectedReciter,
    this.searchQuery = '',
    this.downloadCounts = const {},
    this.errorMessage,
  });

  /// Create initial state
  factory ReciterUIState.initial(ReciterEntity selectedReciter) =>
      ReciterUIState(selectedReciter: selectedReciter);

  /// Get available reciters (excluding selected)
  List<ReciterEntity> get availableReciters =>
      filteredReciters.where((r) => r.id != selectedReciter.id).toList();

  /// Get download count for a reciter
  int getDownloadCount(int reciterId) => downloadCounts[reciterId] ?? 0;

  @override
  ReciterUIState copyWith({
    bool? isLoading,
    String? userMessage,
    List<ReciterEntity>? allReciters,
    List<ReciterEntity>? filteredReciters,
    ReciterEntity? selectedReciter,
    String? searchQuery,
    Map<int, int>? downloadCounts,
    String? errorMessage,
  }) {
    return ReciterUIState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      allReciters: allReciters ?? this.allReciters,
      filteredReciters: filteredReciters ?? this.filteredReciters,
      selectedReciter: selectedReciter ?? this.selectedReciter,
      searchQuery: searchQuery ?? this.searchQuery,
      downloadCounts: downloadCounts ?? this.downloadCounts,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    allReciters,
    filteredReciters,
    selectedReciter,
    searchQuery,
    downloadCounts,
    errorMessage,
  ];
}
