import 'package:flutter/material.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/quran/audio/data/reciters_data.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/repositories/audio_repository.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_ui_state.dart';

/// Presenter for reciter selection functionality
class ReciterPresenter extends BasePresenter<ReciterUIState>
    with CommonPresenterMixin<ReciterUIState> {
  final AudioRepository _repository;

  @override
  final Obs<ReciterUIState> uiState;

  @override
  ReciterUIState get currentUiState => uiState.value;

  // Search controller
  final TextEditingController searchController = TextEditingController();

  ReciterPresenter(this._repository)
    : uiState = Obs(ReciterUIState.initial(RecitersData.defaultReciter));

  @override
  void onInit() {
    super.onInit();
    _initializePresenter();
    searchController.addListener(_onSearchChanged);
  }

  Future<void> _initializePresenter() async {
    await loadReciters();
    await loadSelectedReciter();
    await loadDownloadCounts();
  }

  /// Load all available reciters
  Future<void> loadReciters() async {
    try {
      uiState.value = uiState.value.copyWith(isLoading: true);

      final reciters = await _repository.getReciters();

      uiState.value = uiState.value.copyWith(
        isLoading: false,
        allReciters: reciters,
        filteredReciters: reciters,
      );
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load reciters: $e',
      );
    }
  }

  /// Load currently selected reciter
  Future<void> loadSelectedReciter() async {
    try {
      final reciter = await _repository.getSelectedReciter();
      uiState.value = uiState.value.copyWith(selectedReciter: reciter);
    } catch (_) {
      // Keep default reciter
    }
  }

  /// Load download counts for all reciters
  Future<void> loadDownloadCounts() async {
    try {
      final counts = <int, int>{};

      for (final reciter in uiState.value.allReciters) {
        final downloaded = await _repository.getDownloadedSurahIds(reciter.id);
        counts[reciter.id] = downloaded.length;
      }

      uiState.value = uiState.value.copyWith(downloadCounts: counts);
    } catch (_) {
      // Ignore errors
    }
  }

  void _onSearchChanged() {
    filterReciters(searchController.text);
  }

  /// Filter reciters by search query
  void filterReciters(String query) {
    final searchQuery = query.toLowerCase().trim();

    if (searchQuery.isEmpty) {
      uiState.value = uiState.value.copyWith(
        searchQuery: '',
        filteredReciters: uiState.value.allReciters,
      );
      return;
    }

    final filtered = uiState.value.allReciters
        .where((r) => r.name.toLowerCase().contains(searchQuery))
        .toList();

    uiState.value = uiState.value.copyWith(
      searchQuery: searchQuery,
      filteredReciters: filtered,
    );
  }

  /// Clear search
  void clearSearch() {
    searchController.clear();
    uiState.value = uiState.value.copyWith(
      searchQuery: '',
      filteredReciters: uiState.value.allReciters,
    );
  }

  /// Select a reciter
  Future<void> selectReciter(ReciterEntity reciter) async {
    try {
      await _repository.saveSelectedReciter(reciter);
      uiState.value = uiState.value.copyWith(selectedReciter: reciter);
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        errorMessage: 'Failed to save reciter selection: $e',
      );
    }
  }

  /// Check if reciter database is downloaded
  Future<bool> isReciterDatabaseDownloaded(int reciterId) async {
    return await _repository.isReciterDatabaseDownloaded(reciterId);
  }

  /// Download reciter database
  Future<bool> downloadReciterDatabase(int reciterId) async {
    try {
      uiState.value = uiState.value.copyWith(isLoading: true);
      final success = await _repository.downloadReciterDatabase(reciterId);
      uiState.value = uiState.value.copyWith(isLoading: false);
      return success;
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isLoading: false,
        errorMessage: 'Failed to download reciter database: $e',
      );
      return false;
    }
  }

  @override
  Future<void> toggleLoading({required bool loading}) async {
    uiState.value = uiState.value.copyWith(isLoading: loading);
  }

  @override
  Future<void> addUserMessage(String message) async {
    uiState.value = uiState.value.copyWith(userMessage: message);
  }

  @override
  void onClose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.onClose();
  }
}
