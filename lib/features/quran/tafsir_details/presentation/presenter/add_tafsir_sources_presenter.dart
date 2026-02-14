import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/dialogs/remove_dialog.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/tafsir_database_service.dart';
import 'package:one_ummah/data/service/tafsir_remote_data_source.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/add_tafsir_sources_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/presentation/presenter/tafsir_details_ui_state.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_local_data_source.dart';
import 'package:one_ummah/features/settings/translation_selection/data/models/translation_file_model.dart';

/// Presenter for Add Tafsir Sources page
/// Manages the business logic for selecting and managing tafsir sources
/// Includes download queue, progress tracking, and search functionality
class AddTafsirSourcesPresenter extends BasePresenter<AddTafsirSourcesUiState>
    with CommonPresenterMixin<AddTafsirSourcesUiState> {
  AddTafsirSourcesPresenter({
    TafsirDatabaseService? tafsirDatabaseService,
    TranslationLocalDataSource? translationLocalDataSource,
    TafsirRemoteDataSource? tafsirRemoteDataSource,
  }) : _tafsirDatabaseService =
           tafsirDatabaseService ?? locate<TafsirDatabaseService>(),
       _translationLocalDataSource =
           translationLocalDataSource ?? locate<TranslationLocalDataSource>(),
       _tafsirRemoteDataSource =
           tafsirRemoteDataSource ?? TafsirRemoteDataSource();

  final TafsirDatabaseService _tafsirDatabaseService;
  final TranslationLocalDataSource _translationLocalDataSource;
  final TafsirRemoteDataSource _tafsirRemoteDataSource;

  @override
  final Obs<AddTafsirSourcesUiState> uiState = Obs<AddTafsirSourcesUiState>(
    AddTafsirSourcesUiState.initial(),
  );

  @override
  AddTafsirSourcesUiState get currentUiState => uiState.value;

  /// Cancel token for active download
  CancelToken? _activeCancelToken;

  /// Stores the original unfiltered sources for search reset
  List<TafsirSourceModel> _allSourcesBackup = [];

  @override
  void onInit() {
    super.onInit();
    _initializeTafsirSources();
  }

  @override
  void onClose() {
    _activeCancelToken?.cancel();
    super.onClose();
  }

  /// Initialize tafsir sources from JSON catalog and check actual download status
  Future<void> _initializeTafsirSources() async {
    try {
      // Load tafsir catalog from JSON file
      final List<TafsirSourceModel> catalogSources = await _loadTafsirCatalog();

      // Load saved selected sources from storage
      final List<TafsirSourceModel> savedSources = await _tafsirDatabaseService
          .getSelectedTafsirSources();

      // Get list of available (downloaded) tafseers
      final List<String> availableTafsirs = await _tafsirDatabaseService
          .getAvailableTafsirs();

      // Merge catalog with saved sources (preserving visibility settings)
      // Track how many are already visible to enforce max limit
      int visibleCount = 0;
      final List<TafsirSourceModel> sources = await Future.wait(
        catalogSources.map((source) async {
          // Check if this source was saved with visibility settings
          final TafsirSourceModel? savedSource = savedSources
              .where((s) => s.id == source.id)
              .firstOrNull;

          // Check if tafsir database file exists
          final bool isDownloaded =
              availableTafsirs.contains(source.id) ||
              await _tafsirDatabaseService.tafsirExists(source.id);

          bool newIsVisibleInTabBar = savedSource?.isVisibleInTabBar ?? source.isVisibleInTabBar;
          final newIsSelected = savedSource?.isSelected ?? source.isSelected;

          // Enforce max tafsir tabs limit
          if (isDownloaded && newIsVisibleInTabBar) {
            if (visibleCount >= TafsirDetailsUiState.maxTafsirTabs) {
              newIsVisibleInTabBar = false;
            } else {
              visibleCount++;
            }
          }

          return source.copyWith(
            isVisibleInTabBar: newIsVisibleInTabBar,
            isSelected: newIsSelected,
            downloadStatus: isDownloaded
                ? TafsirDownloadStatus.downloaded
                : TafsirDownloadStatus.notDownloaded,
          );
        }),
      );

      _allSourcesBackup = sources;

      // Calculate language total sizes
      final Map<String, String> languageSizes = _calculateLanguageSizes(
        sources,
      );

      // Count available downloads
      final int availableCount = sources.where((s) => !s.isDownloaded).length;

      uiState.value = uiState.value.copyWith(
        allSources: sources,
        filteredSources: sources,
        languageTotalSizes: languageSizes,
        totalAvailableCount: availableCount,
      );
    } catch (e) {
      // Error initializing tafsir sources
    }
  }

  /// Load tafsir catalog from JSON file
  Future<List<TafsirSourceModel>> _loadTafsirCatalog() async {
    try {
      final config = await _translationLocalDataSource.loadTranslationConfig();
      final List<TafsirSourceModel> sources = [];

      for (final entry in config.tafseers.entries) {
        for (final TranslationFileModel file in entry.value) {
          sources.add(
            TafsirSourceModel(
              id: file.fileName,
              name: file.name,
              authorEn: file
                  .name, // Use name as author since JSON doesn't have separate author
              authorBn: file.name,
              language: file.language,
              languageCode: file.languageCode.toUpperCase(),
              sizeEn: '${file.size} MB',
              sizeBn: '${file.size} MB',
              downloadUrl: file.link,
              downloadStatus: TafsirDownloadStatus.notDownloaded,
            ),
          );
        }
      }

      return sources;
    } catch (e) {
      return [];
    }
  }

  /// Calculate total sizes for each language
  Map<String, String> _calculateLanguageSizes(List<TafsirSourceModel> sources) {
    final Map<String, double> sizesInMb = {};

    for (final TafsirSourceModel source in sources) {
      if (source.downloadStatus != TafsirDownloadStatus.downloaded) {
        // Extract numeric size from string (e.g., "25 MB" -> 25)
        final String sizeStr = source.sizeEn.replaceAll(RegExp(r'[^0-9.]'), '');
        final double size = double.tryParse(sizeStr) ?? 0;

        sizesInMb[source.languageCode] =
            (sizesInMb[source.languageCode] ?? 0) + size;
      }
    }

    return sizesInMb.map(
      (key, value) => MapEntry(key, '${value.toStringAsFixed(1)} MB'),
    );
  }

  // ==================== Search Functionality ====================

  /// Handle search query changes
  void onSearchQueryChanged(String query) {
    final String trimmedQuery = query.trim().toLowerCase();

    if (trimmedQuery.isEmpty) {
      // Reset to all sources
      uiState.value = uiState.value.copyWith(
        searchQuery: '',
        filteredSources: _allSourcesBackup,
        allSources: _allSourcesBackup,
      );
      return;
    }

    // Filter sources by name or language
    final List<TafsirSourceModel> filtered = _allSourcesBackup.where((source) {
      final String name = source.name.toLowerCase();
      final String language = source.language.toLowerCase();
      final String author = source.authorEn.toLowerCase();
      return name.contains(trimmedQuery) ||
          language.contains(trimmedQuery) ||
          author.contains(trimmedQuery);
    }).toList();

    uiState.value = uiState.value.copyWith(
      searchQuery: query,
      filteredSources: filtered,
      allSources: filtered,
    );
  }

  /// Clear search query
  void clearSearch() {
    uiState.value = uiState.value.copyWith(
      searchQuery: '',
      filteredSources: _allSourcesBackup,
      allSources: _allSourcesBackup,
    );
  }

  // ==================== Download Management ====================

  /// Initiate download for a tafsir source
  void initiateDownload(String id, BuildContext context) {
    final TafsirSourceModel? source = _findSourceById(id);
    if (source == null) return;

    // If already downloaded, handle deletion
    if (source.isDownloaded) {
      deleteSource(id, context);
      return;
    }

    // If already downloading or queued, cancel
    if (source.isDownloading || source.isQueued) {
      cancelDownload(id);
      return;
    }

    // If currently downloading another file, add to queue
    if (currentUiState.isDownloading) {
      _addToQueue(id);
      return;
    }

    // Start download
    _startDownload(id);
  }

  /// Add source to download queue
  void _addToQueue(String id) {
    final List<String> currentQueue = List<String>.from(
      currentUiState.downloadQueue,
    );
    if (!currentQueue.contains(id)) {
      currentQueue.add(id);

      // Update source queue position
      _updateSource(id, (source) {
        return source.copyWith(
          downloadStatus: TafsirDownloadStatus.queued,
          queuePosition: currentQueue.length,
        );
      });

      uiState.value = uiState.value.copyWith(downloadQueue: currentQueue);
    }
  }

  /// Start downloading a tafsir
  void _startDownload(String id) {
    final TafsirSourceModel? source = _findSourceById(id);
    if (source == null || source.downloadUrl == null) {
      return;
    }

    // Update source to downloading state
    _updateSource(id, (source) {
      return source.copyWith(
        downloadStatus: TafsirDownloadStatus.downloading,
        downloadProgress: 0,
        queuePosition: 0,
      );
    });

    uiState.value = uiState.value.copyWith(
      isDownloading: true,
      activeDownloadId: id,
    );

    // Start actual download
    _performDownload(id, source.downloadUrl!);
  }

  /// Perform the actual download
  Future<void> _performDownload(String id, String downloadUrl) async {
    _activeCancelToken = CancelToken();

    try {
      // Get the file path for saving
      final String filePath = await _tafsirDatabaseService.getDatabaseFilePath(
        id,
      );

      // Download the file with progress tracking
      await _tafsirRemoteDataSource.downloadDatabase(
        url: downloadUrl,
        fileName: filePath,
        onProgress: (percentage) {
          _updateSource(id, (source) {
            return source.copyWith(downloadProgress: percentage);
          });
        },
        cancelToken: _activeCancelToken,
      );

      // Validate the downloaded file
      final bool isValid = await _tafsirDatabaseService.isValidTafsirDatabase(
        id,
      );

      if (isValid) {
        // Add to available tafseers list
        await _tafsirDatabaseService.addToAvailableTafsirs(id);
        _completeDownload(id);
      } else {
        // Delete invalid file and mark as failed
        await _tafsirDatabaseService.deleteTafsir(id);
        _failDownload(id, 'Downloaded file is invalid');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        // Delete partial file on cancel
        await _tafsirDatabaseService.deleteTafsir(id);
      } else {
        _failDownload(id, 'Network error: ${e.message}');
      }
    } catch (e) {
      _failDownload(id, 'Download failed: $e');
    }
  }

  /// Mark download as failed
  void _failDownload(String id, String error) {
    _updateSource(id, (source) {
      return source.copyWith(
        downloadStatus: TafsirDownloadStatus.notDownloaded,
        downloadProgress: 0,
      );
    });

    // Check if this language is still downloading all
    _cleanupLanguageDownloadState(id);

    // Process next in queue
    _processNextInQueue();
  }

  /// Complete download and process queue
  void _completeDownload(String id) {
    // Check if we can add more to tab bar
    final int currentVisibleCount = currentUiState.allSources
        .where((s) => s.isVisibleInTabBar && s.isDownloaded)
        .length;
    final bool canAddToTabBar =
        currentVisibleCount < TafsirDetailsUiState.maxTafsirTabs;

    // Update source to downloaded state
    _updateSource(id, (source) {
      return source.copyWith(
        downloadStatus: TafsirDownloadStatus.downloaded,
        downloadProgress: 100,
        isSelected: true,
        isVisibleInTabBar: canAddToTabBar,
      );
    });

    // Update available count
    final int newCount = currentUiState.totalAvailableCount - 1;

    // Recalculate language sizes
    final Map<String, String> languageSizes = _calculateLanguageSizes(
      currentUiState.allSources,
    );

    uiState.value = uiState.value.copyWith(
      totalAvailableCount: newCount < 0 ? 0 : newCount,
      languageTotalSizes: languageSizes,
    );

    // Persist the selected sources to storage
    _saveSelectedSources();

    // Check if this language is still downloading all
    _cleanupLanguageDownloadState(id);

    // Process next in queue
    _processNextInQueue();
  }

  /// Process next download in queue
  void _processNextInQueue() {
    final List<String> queue = List<String>.from(currentUiState.downloadQueue);

    if (queue.isEmpty) {
      uiState.value = uiState.value.copyWith(
        isDownloading: false,
        clearActiveDownloadId: true,
      );
      return;
    }

    // Get next ID from queue
    final String nextId = queue.removeAt(0);

    // Check if this source still exists and is not already downloaded
    final source = _findSourceById(nextId);
    if (source == null ||
        source.isDownloaded ||
        source.downloadStatus == TafsirDownloadStatus.notDownloaded) {
      uiState.value = uiState.value.copyWith(downloadQueue: queue);
      _processNextInQueue();
      return;
    }

    uiState.value = uiState.value.copyWith(downloadQueue: queue);

    // Update queue positions
    _updateQueuePositions(queue);

    // Start downloading next
    _startDownload(nextId);
  }

  /// Update queue positions after removal
  void _updateQueuePositions(List<String> queue) {
    for (int i = 0; i < queue.length; i++) {
      _updateSource(queue[i], (source) {
        return source.copyWith(queuePosition: i + 1);
      });
    }
  }

  /// Cancel a download or remove from queue
  void cancelDownload(String id) {
    final TafsirSourceModel? source = _findSourceById(id);
    if (source == null) return;

    if (source.isDownloading) {
      // Cancel active download
      _activeCancelToken?.cancel();
      _activeCancelToken = null;

      _updateSource(id, (source) {
        return source.copyWith(
          downloadStatus: TafsirDownloadStatus.notDownloaded,
          downloadProgress: 0,
        );
      });

      // Check if this language is still downloading all
      _cleanupLanguageDownloadState(id);

      // Process next in queue
      _processNextInQueue();
    } else if (source.isQueued) {
      // Remove from queue
      final List<String> queue = List<String>.from(
        currentUiState.downloadQueue,
      );
      queue.remove(id);

      _updateSource(id, (source) {
        return source.copyWith(
          downloadStatus: TafsirDownloadStatus.notDownloaded,
          queuePosition: 0,
        );
      });

      _updateQueuePositions(queue);
      uiState.value = uiState.value.copyWith(downloadQueue: queue);

      // Check if this language is still downloading all
      _cleanupLanguageDownloadState(id);
    }
  }

  /// Check if any items in a language are still downloading or queued
  /// If not, remove language from downloadingAllLanguages set
  void _cleanupLanguageDownloadState(String sourceId) {
    final source = _findSourceById(sourceId);
    if (source == null) return;

    final String languageCode = source.languageCode;
    if (!currentUiState.downloadingAllLanguages.contains(languageCode)) return;

    // Check if any other source in this language is still downloading or queued
    final bool stillActive = currentUiState.allSources.any(
      (s) =>
          s.id != sourceId &&
          s.languageCode == languageCode &&
          (s.isDownloading || s.isQueued),
    );

    if (!stillActive) {
      final Set<String> updated = Set<String>.from(
        currentUiState.downloadingAllLanguages,
      );
      updated.remove(languageCode);
      uiState.value = uiState.value.copyWith(downloadingAllLanguages: updated);
    }
  }

  /// Download all tafsirs for a specific language
  void downloadAllByLanguage(String languageCode, BuildContext context) {
    final List<TafsirSourceModel> languageSources = currentUiState.allSources
        .where(
          (s) =>
              s.languageCode == languageCode &&
              s.downloadStatus == TafsirDownloadStatus.notDownloaded,
        )
        .toList();

    if (languageSources.isEmpty) return;

    // Update state to show loading on 'Download All' button
    final Set<String> updated = Set<String>.from(
      currentUiState.downloadingAllLanguages,
    );
    updated.add(languageCode);
    uiState.value = uiState.value.copyWith(downloadingAllLanguages: updated);

    for (final TafsirSourceModel source in languageSources) {
      initiateDownload(source.id, context);
    }
  }

  /// Cancel all downloads for a specific language
  void cancelDownloadByLanguage(String languageCode) {
    // 1. Update state to hide loading on 'Download All' button
    final Set<String> updated = Set<String>.from(
      currentUiState.downloadingAllLanguages,
    );
    updated.remove(languageCode);
    uiState.value = uiState.value.copyWith(downloadingAllLanguages: updated);

    // 2. Identify all sources in this language that are queued
    final List<String> currentQueue = List<String>.from(
      currentUiState.downloadQueue,
    );
    final List<TafsirSourceModel> languageSources = currentUiState.allSources
        .where((s) => s.languageCode == languageCode)
        .toList();

    // 3. Remove all queued items for this language at once
    for (final source in languageSources) {
      if (source.isQueued) {
        currentQueue.remove(source.id);
        _updateSource(
          source.id,
          (s) => s.copyWith(
            downloadStatus: TafsirDownloadStatus.notDownloaded,
            queuePosition: 0,
          ),
        );
      }
    }

    // 4. Update queue positions and state
    _updateQueuePositions(currentQueue);
    uiState.value = uiState.value.copyWith(downloadQueue: currentQueue);

    // 5. If the active download is in this language, cancel it
    final String? activeId = currentUiState.activeDownloadId;
    if (activeId != null) {
      final activeSource = _findSourceById(activeId);
      if (activeSource != null && activeSource.languageCode == languageCode) {
        cancelDownload(activeId);
      }
    }
  }

  /// Delete a downloaded tafsir with confirmation dialog
  Future<void> deleteSource(String id, BuildContext context) async {
    final TafsirSourceModel? source = _findSourceById(id);
    if (source == null || source.isBundled) return;

    await RemoveDialog.show(
      context: context,
      title: source.name,
      onRemove: () async {
        // Delete the actual file
        await _tafsirDatabaseService.deleteTafsir(id);

        // Remove from available list
        await _tafsirDatabaseService.removeFromAvailableTafsirs(id);

        _updateSource(id, (source) {
          return source.copyWith(
            downloadStatus: TafsirDownloadStatus.notDownloaded,
            isSelected: false,
            isVisibleInTabBar: false,
            downloadProgress: 0,
          );
        });

        // Persist the changes to storage
        _saveSelectedSources();

        // Update available count and language sizes
        final Map<String, String> languageSizes = _calculateLanguageSizes(
          currentUiState.allSources,
        );

        uiState.value = uiState.value.copyWith(
          totalAvailableCount: currentUiState.totalAvailableCount + 1,
          languageTotalSizes: languageSizes,
        );
      },
    );
  }

  // ==================== Selection Management ====================

  /// Toggle selection of a tafsir source (for checkbox in downloaded section)
  void toggleSourceSelection(String id) {
    _updateSource(id, (source) {
      return source.copyWith(isSelected: !source.isSelected);
    });
  }

  /// Toggle tab bar visibility of a tafsir source
  void toggleTabBarVisibility(String id, BuildContext context) {
    // Ensure at least one source remains visible
    final List<TafsirSourceModel> currentlyVisible = currentUiState.allSources
        .where((s) => s.isVisibleInTabBar && s.isDownloaded)
        .toList();

    final TafsirSourceModel? source = _findSourceById(id);
    if (source == null) {
      return;
    }

    // Don't allow hiding if it's the last visible one
    if (source.isVisibleInTabBar && currentlyVisible.length <= 1) {
      return;
    }

    // Don't allow adding more than maxTafsirTabs
    if (!source.isVisibleInTabBar &&
        currentlyVisible.length >= TafsirDetailsUiState.maxTafsirTabs) {
      addUserMessage(context.l10n.maxTafsirSelectionReached);
      return;
    }

    _updateSource(id, (source) {
      return source.copyWith(isVisibleInTabBar: !source.isVisibleInTabBar);
    });

    // Persist the changes to storage
    _saveSelectedSources();
  }

  // ==================== Getters ====================

  /// Get downloaded/selected sources
  List<TafsirSourceModel> get downloadedSources {
    return currentUiState.allSources
        .where((source) => source.isDownloaded)
        .toList();
  }

  /// Get sources available for download grouped by language
  Map<String, List<TafsirSourceModel>> get availableSourcesByLanguage {
    final Map<String, List<TafsirSourceModel>> grouped = {};

    for (final TafsirSourceModel source in currentUiState.allSources) {
      if (!source.isDownloaded) {
        grouped.putIfAbsent(source.language, () => []).add(source);
      }
    }

    return grouped;
  }

  /// Get sources for a specific language (for download section)
  List<TafsirSourceModel> getSourcesByLanguage(String languageCode) {
    return currentUiState.allSources
        .where(
          (source) =>
              source.languageCode == languageCode && !source.isDownloaded,
        )
        .toList();
  }

  /// Get tafsirs visible in tab bar
  List<TafsirSourceModel> get visibleInTabBar {
    return downloadedSources
        .where((source) => source.isVisibleInTabBar)
        .toList();
  }

  /// Legacy getters for backward compatibility
  List<TafsirSourceModel> get selectedSources => downloadedSources;

  List<TafsirSourceModel> get bengaliSources => getSourcesByLanguage('BN');

  List<TafsirSourceModel> get englishSources => getSourcesByLanguage('EN');

  List<TafsirSourceModel> get arabicSources => getSourcesByLanguage('AR');

  List<TafsirSourceModel> get urduSources => getSourcesByLanguage('UR');

  /// Check if any tafsir in a language is downloading or queued
  bool isLanguageDownloading(String languageCode) {
    return currentUiState.downloadingAllLanguages.contains(languageCode);
  }

  /// Get overall download progress for a language
  int getLanguageDownloadProgress(String languageCode) {
    final List<TafsirSourceModel> languageSources = currentUiState.allSources
        .where((s) => s.languageCode == languageCode)
        .toList();

    final List<TafsirSourceModel> notDownloaded = languageSources
        .where((s) => !s.isDownloaded)
        .toList();

    if (notDownloaded.isEmpty) return 100;

    // Calculate progress as number of downloaded files / total files in language
    final int downloadedInLanguage = languageSources
        .where((s) => s.isDownloaded)
        .length;
    final int totalInLanguage = languageSources.length;

    // Add progress of currently downloading file if any
    double currentProgress = 0;
    final downloadingSource = languageSources
        .where((s) => s.isDownloading)
        .firstOrNull;
    if (downloadingSource != null) {
      currentProgress = downloadingSource.downloadProgress / 100.0;
    }

    final double overallProgress =
        (downloadedInLanguage + currentProgress) / totalInLanguage;
    return (overallProgress * 100).toInt();
  }

  /// Check if a source is selected
  bool isSourceSelected(String id) {
    return _findSourceById(id)?.isSelected ?? false;
  }

  /// Get queue position for a source
  int getQueuePosition(String id) {
    return _findSourceById(id)?.queuePosition ?? 0;
  }

  /// Check if source is downloading
  bool isSourceDownloading(String id) {
    return _findSourceById(id)?.isDownloading ?? false;
  }

  // ==================== Helper Methods ====================

  /// Find source by ID
  TafsirSourceModel? _findSourceById(String id) {
    try {
      return currentUiState.allSources.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Update a source using a transformer function
  void _updateSource(
    String id,
    TafsirSourceModel Function(TafsirSourceModel) transform,
  ) {
    final List<TafsirSourceModel> updatedSources = currentUiState.allSources
        .map((source) {
          if (source.id == id) {
            return transform(source);
          }
          return source;
        })
        .toList();

    final List<TafsirSourceModel> updatedFiltered = currentUiState
        .filteredSources
        .map((source) {
          if (source.id == id) {
            return transform(source);
          }
          return source;
        })
        .toList();

    // Also update backup source list to keep search in sync
    _allSourcesBackup = _allSourcesBackup.map((source) {
      if (source.id == id) {
        return transform(source);
      }
      return source;
    }).toList();

    uiState.value = uiState.value.copyWith(
      allSources: updatedSources,
      filteredSources: updatedFiltered,
    );
  }

  /// Save selected tafsir sources to persistent storage
  void _saveSelectedSources() {
    final List<TafsirSourceModel> sourcesToSave = currentUiState.allSources
        .where((s) => s.isDownloaded && s.isSelected)
        .toList();
    _tafsirDatabaseService.saveSelectedTafsirSources(sourcesToSave);
  }
}
