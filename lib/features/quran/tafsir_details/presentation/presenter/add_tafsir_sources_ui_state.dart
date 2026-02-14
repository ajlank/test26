import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';

/// UI State for Add Tafsir Sources page
/// Immutable state class following MVP architecture
class AddTafsirSourcesUiState extends BaseUiState {
  /// All available tafsir sources
  final List<TafsirSourceModel> allSources;

  /// Filtered sources for display (based on search)
  final List<TafsirSourceModel> filteredSources;

  /// Current search query
  final String searchQuery;

  /// ID of currently downloading tafsir (null if none)
  final String? activeDownloadId;

  /// Whether a download is in progress
  final bool isDownloading;

  /// Languages where 'Download All' was clicked
  final Set<String> downloadingAllLanguages;

  /// Download queue (IDs of tafsirs waiting to download)
  final List<String> downloadQueue;

  /// Total size of available downloads grouped by language
  final Map<String, String> languageTotalSizes;

  /// Total count of available tafsirs to download
  final int totalAvailableCount;

  const AddTafsirSourcesUiState({
    super.isLoading = false,
    super.userMessage,
    this.allSources = const [],
    this.filteredSources = const [],
    this.searchQuery = '',
    this.activeDownloadId,
    this.isDownloading = false,
    this.downloadingAllLanguages = const {},
    this.downloadQueue = const [],
    this.languageTotalSizes = const {},
    this.totalAvailableCount = 0,
  });

  /// Factory constructor for initial state
  factory AddTafsirSourcesUiState.initial() {
    return const AddTafsirSourcesUiState(
      isLoading: false,
      allSources: [],
      filteredSources: [],
      searchQuery: '',
      downloadQueue: [],
      downloadingAllLanguages: {},
      languageTotalSizes: {},
      totalAvailableCount: 0,
    );
  }

  @override
  AddTafsirSourcesUiState copyWith({
    bool? isLoading,
    String? userMessage,
    List<TafsirSourceModel>? allSources,
    List<TafsirSourceModel>? filteredSources,
    String? searchQuery,
    String? activeDownloadId,
    bool? isDownloading,
    List<String>? downloadQueue,
    Set<String>? downloadingAllLanguages,
    Map<String, String>? languageTotalSizes,
    int? totalAvailableCount,
    bool clearActiveDownloadId = false,
  }) {
    return AddTafsirSourcesUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      allSources: allSources ?? this.allSources,
      filteredSources: filteredSources ?? this.filteredSources,
      searchQuery: searchQuery ?? this.searchQuery,
      activeDownloadId: clearActiveDownloadId
          ? null
          : (activeDownloadId ?? this.activeDownloadId),
      isDownloading: isDownloading ?? this.isDownloading,
      downloadingAllLanguages:
          downloadingAllLanguages ?? this.downloadingAllLanguages,
      downloadQueue: downloadQueue ?? this.downloadQueue,
      languageTotalSizes: languageTotalSizes ?? this.languageTotalSizes,
      totalAvailableCount: totalAvailableCount ?? this.totalAvailableCount,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    allSources,
    filteredSources,
    searchQuery,
    activeDownloadId,
    isDownloading,
    downloadingAllLanguages,
    downloadQueue,
    languageTotalSizes,
    totalAvailableCount,
  ];
}
