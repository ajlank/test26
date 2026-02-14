import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class ReciterDownloadsUiState extends BaseUiState {
  final ReciterEntity reciter;
  final List<SurahEntity> allSurahs;
  final List<SurahEntity> filteredSurahs;
  final Set<int> downloadedSurahIds;
  final String searchQuery;
  final Map<int, double> downloadProgressBySurahId; // surahId -> 0..1
  final int? currentDownloadingSurahId;
  final bool isDownloadingAll;
  final bool isReciterDatabaseDownloaded;

  const ReciterDownloadsUiState({
    super.isLoading = false,
    super.userMessage,
    required this.reciter,
    this.allSurahs = const [],
    this.filteredSurahs = const [],
    this.downloadedSurahIds = const {},
    this.searchQuery = '',
    this.downloadProgressBySurahId = const {},
    this.currentDownloadingSurahId,
    this.isDownloadingAll = false,
    this.isReciterDatabaseDownloaded = false,
  });

  factory ReciterDownloadsUiState.initial(ReciterEntity reciter) {
    return ReciterDownloadsUiState(reciter: reciter, isLoading: true);
  }

  int get downloadedCount => downloadedSurahIds.length;

  bool isSurahDownloaded(int surahId) => downloadedSurahIds.contains(surahId);

  double? progressFor(int surahId) => downloadProgressBySurahId[surahId];

  @override
  ReciterDownloadsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    ReciterEntity? reciter,
    List<SurahEntity>? allSurahs,
    List<SurahEntity>? filteredSurahs,
    Set<int>? downloadedSurahIds,
    String? searchQuery,
    Map<int, double>? downloadProgressBySurahId,
    int? currentDownloadingSurahId,
    bool? isDownloadingAll,
    bool? isReciterDatabaseDownloaded,
  }) {
    return ReciterDownloadsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      reciter: reciter ?? this.reciter,
      allSurahs: allSurahs ?? this.allSurahs,
      filteredSurahs: filteredSurahs ?? this.filteredSurahs,
      downloadedSurahIds: downloadedSurahIds ?? this.downloadedSurahIds,
      searchQuery: searchQuery ?? this.searchQuery,
      downloadProgressBySurahId:
          downloadProgressBySurahId ?? this.downloadProgressBySurahId,
      currentDownloadingSurahId:
          currentDownloadingSurahId ?? this.currentDownloadingSurahId,
      isDownloadingAll: isDownloadingAll ?? this.isDownloadingAll,
      isReciterDatabaseDownloaded:
          isReciterDatabaseDownloaded ?? this.isReciterDatabaseDownloaded,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    reciter,
    allSurahs,
    filteredSurahs,
    downloadedSurahIds,
    searchQuery,
    downloadProgressBySurahId,
    currentDownloadingSurahId,
    isDownloadingAll,
    isReciterDatabaseDownloaded,
  ];
}
