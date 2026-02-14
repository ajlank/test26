import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/repositories/audio_repository.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_downloads_ui_state.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class ReciterDownloadsPresenter extends BasePresenter<ReciterDownloadsUiState>
    with CommonPresenterMixin<ReciterDownloadsUiState> {
  final AudioRepository _audioRepository;
  final SurahRepository _surahRepository;

  @override
  final Obs<ReciterDownloadsUiState> uiState;

  @override
  ReciterDownloadsUiState get currentUiState => uiState.value;

  final TextEditingController searchController = TextEditingController();

  CancelToken? _currentCancelToken;
  bool _cancelAllRequested = false;

  ReciterDownloadsPresenter(
    this._audioRepository,
    this._surahRepository, {
    required ReciterEntity reciter,
  }) : uiState = Obs(ReciterDownloadsUiState.initial(reciter));

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(_onSearchChanged);
    unawaited(_initialize());
  }

  Future<void> _initialize() async {
    try {
      uiState.value = currentUiState.copyWith(isLoading: true);

      final results = await Future.wait([
        _surahRepository.getAllSurahs(),
        _audioRepository.getDownloadedSurahIds(currentUiState.reciter.id),
        _audioRepository.isReciterDatabaseDownloaded(currentUiState.reciter.id),
      ]);

      final List<SurahEntity> surahs = results[0] as List<SurahEntity>;
      final List<int> downloaded = results[1] as List<int>;
      final bool isDbDownloaded = results[2] as bool;

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        allSurahs: surahs,
        filteredSurahs: surahs,
        downloadedSurahIds: downloaded.toSet(),
        isReciterDatabaseDownloaded: isDbDownloaded,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load downloads: $e',
      );
    }
  }

  void _onSearchChanged() {
    filterSurahs(searchController.text);
  }

  void filterSurahs(String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) {
      uiState.value = currentUiState.copyWith(
        searchQuery: '',
        filteredSurahs: currentUiState.allSurahs,
      );
      return;
    }

    final filtered = currentUiState.allSurahs.where((s) {
      return s.serial.toString().contains(q) ||
          s.nameEn.toLowerCase().contains(q) ||
          s.nameBn.toLowerCase().contains(q) ||
          s.name.toLowerCase().contains(q);
    }).toList();

    uiState.value = currentUiState.copyWith(
      searchQuery: q,
      filteredSurahs: filtered,
    );
  }

  Future<void> refreshDownloaded() async {
    final downloaded = await _audioRepository.getDownloadedSurahIds(
      currentUiState.reciter.id,
    );
    uiState.value = currentUiState.copyWith(
      downloadedSurahIds: downloaded.toSet(),
    );
  }

  Future<void> ensureReciterDatabase() async {
    try {
      uiState.value = currentUiState.copyWith(isLoading: true);
      final success = await _audioRepository.downloadReciterDatabase(
        currentUiState.reciter.id,
      );
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        isReciterDatabaseDownloaded: success,
        userMessage: success
            ? 'Reciter database downloaded'
            : 'Failed to download database',
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed: $e',
      );
    }
  }

  Future<void> downloadSurah(int surahId) async {
    if (_currentCancelToken != null) return;
    if (currentUiState.isSurahDownloaded(surahId)) return;

    _cancelAllRequested = false;
    _currentCancelToken = CancelToken();

    uiState.value = currentUiState.copyWith(
      currentDownloadingSurahId: surahId,
      downloadProgressBySurahId: {
        ...currentUiState.downloadProgressBySurahId,
        surahId: 0,
      },
    );

    try {
      await _audioRepository.downloadSurahAudio(
        surahId,
        currentUiState.reciter.id,
        cancelToken: _currentCancelToken,
        onProgress: (progress) {
          if (isClosed) return;
          uiState.value = currentUiState.copyWith(
            downloadProgressBySurahId: {
              ...currentUiState.downloadProgressBySurahId,
              surahId: progress.clamp(0.0, 1.0).toDouble(),
            },
          );
        },
      );

      final updated = {...currentUiState.downloadedSurahIds}..add(surahId);
      final progressMap = {...currentUiState.downloadProgressBySurahId}
        ..remove(surahId);

      uiState.value = currentUiState.copyWith(
        downloadedSurahIds: updated,
        downloadProgressBySurahId: progressMap,
        currentDownloadingSurahId: null,
      );
    } catch (e) {
      final progressMap = {...currentUiState.downloadProgressBySurahId}
        ..remove(surahId);
      final msg = e is DioException && CancelToken.isCancel(e)
          ? 'Download cancelled'
          : 'Failed to download: $e';

      uiState.value = currentUiState.copyWith(
        downloadProgressBySurahId: progressMap,
        currentDownloadingSurahId: null,
        userMessage: msg,
      );
    } finally {
      _currentCancelToken = null;
    }
  }

  Future<void> deleteSurah(int surahId) async {
    if (_currentCancelToken != null &&
        currentUiState.currentDownloadingSurahId == surahId) {
      cancelDownloads();
      return;
    }

    await _audioRepository.deleteSurahAudio(surahId, currentUiState.reciter.id);
    final updated = {...currentUiState.downloadedSurahIds}..remove(surahId);
    uiState.value = currentUiState.copyWith(downloadedSurahIds: updated);
  }

  Future<void> downloadAll() async {
    if (currentUiState.isDownloadingAll) return;
    if (_currentCancelToken != null) return;

    final toDownload = currentUiState.allSurahs
        .map((s) => s.serial)
        .where((id) => !currentUiState.isSurahDownloaded(id))
        .toList();

    if (toDownload.isEmpty) {
      uiState.value = currentUiState.copyWith(
        userMessage: 'All surahs already downloaded',
      );
      return;
    }

    _cancelAllRequested = false;
    uiState.value = currentUiState.copyWith(isDownloadingAll: true);

    for (final surahId in toDownload) {
      if (_cancelAllRequested || isClosed) break;
      try {
        await downloadSurah(surahId);
      } catch (_) {
        // continue with other surahs
      }
    }

    uiState.value = currentUiState.copyWith(
      isDownloadingAll: false,
      currentDownloadingSurahId: null,
    );
  }

  void cancelDownloads() {
    _cancelAllRequested = true;
    _currentCancelToken?.cancel();
    _currentCancelToken = null;
    uiState.value = currentUiState.copyWith(
      isDownloadingAll: false,
      currentDownloadingSurahId: null,
    );
  }

  @override
  void onClose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    cancelDownloads();
    super.onClose();
  }
}
