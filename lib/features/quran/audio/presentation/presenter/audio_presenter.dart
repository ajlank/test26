import 'dart:async';

import 'package:just_audio/just_audio.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/quran/audio/data/reciters_data.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/repositories/audio_repository.dart';
import 'package:one_ummah/features/quran/audio/domain/services/audio_player_service.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/verse_timing_entity.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_ui_state.dart';

/// Presenter for audio playback functionality
class AudioPresenter extends BasePresenter<AudioUIState>
    with CommonPresenterMixin<AudioUIState> {
  final AudioRepository _repository;
  final AudioPlayerService _playerService;
  bool _repeatSeekInProgress = false;
  int _playbackSession = 0;

  @override
  final Obs<AudioUIState> uiState;

  @override
  AudioUIState get currentUiState => uiState.value;

  // Stream for notifying listeners about current ayah changes
  final StreamController<int?> _currentAyahController =
      StreamController<int?>.broadcast();
  Stream<int?> get currentAyahStream => _currentAyahController.stream;

  AudioPresenter(this._repository, this._playerService)
    : uiState = Obs(AudioUIState.initial(RecitersData.defaultReciter));

  @override
  void onInit() {
    super.onInit();
    _initializePresenter();
  }

  Future<void> _initializePresenter() async {
    await _playerService.initialize();
    await _loadSelectedReciter();
    _setupAudioListeners();
  }

  void _invalidatePendingPlayback() {
    _playbackSession++;
    _repeatSeekInProgress = false;
  }

  Future<void> _loadSelectedReciter() async {
    try {
      final reciter = await _repository.getSelectedReciter();
      uiState.value = uiState.value.copyWith(selectedReciter: reciter);
    } catch (_) {
      // Keep default reciter
    }
  }

  void _setupAudioListeners() {
    // Listen to position changes
    addSubscription(
      _playerService.positionStream.listen((position) async {
        if (isClosed) return;
        uiState.value = uiState.value.copyWith(currentPosition: position);

        final timings = uiState.value.verseTimings;
        if (timings.isEmpty) return;

        final storedAyah = uiState.value.currentAyahIndex;
        final computedAyah = uiState.value.getCurrentAyah();

        if (!_repeatSeekInProgress &&
            storedAyah != null &&
            computedAyah != null &&
            computedAyah != storedAyah &&
            uiState.value.ayahRepeatCount > 0) {
          final didRepeat = await _handleAyahRepetition(timings, storedAyah);
          if (didRepeat) return;
        }

        if (!_repeatSeekInProgress &&
            computedAyah != null &&
            uiState.value.ayahRepeatCount > 0 &&
            storedAyah == computedAyah) {
          final didRepeat = await _maybeRepeatAtAyahEnd(
            timings: timings,
            ayahNumber: computedAyah,
            position: position,
          );
          if (didRepeat) return;
        }

        // Calculate and notify current ayah
        if (computedAyah != uiState.value.currentAyahIndex) {
          uiState.value = uiState.value.copyWith(
            currentAyahIndex: computedAyah,
            repeatCount: 0,
            isRepeating: false,
          );
          _currentAyahController.add(computedAyah);
        }
      }),
    );

    // Listen to duration changes
    addSubscription(
      _playerService.durationStream.listen((duration) {
        if (isClosed) return;
        uiState.value = uiState.value.copyWith(totalDuration: duration);
      }),
    );

    // Listen to player state changes
    addSubscription(
      _playerService.playerStateStream.listen((state) async {
        if (isClosed) return;

        final isPlaying = state.playing;
        final isPaused =
            !state.playing &&
            state.processingState != ProcessingState.completed &&
            state.processingState != ProcessingState.idle;
        final isLoading =
            state.processingState == ProcessingState.loading ||
            state.processingState == ProcessingState.buffering;

        uiState.value = uiState.value.copyWith(
          isPlaying: isPlaying,
          isPaused: isPaused,
          isLoading: isLoading,
        );

        // Handle completion
        if (state.processingState == ProcessingState.completed) {
          final didRepeat = await _maybeRepeatOnCompletion();
          if (!didRepeat) {
            await _handlePlaybackComplete();
          }
        }
      }),
    );
  }

  Future<bool> _maybeRepeatOnCompletion() async {
    final timings = uiState.value.verseTimings;
    final currentAyah = uiState.value.currentAyahIndex;
    if (timings.isEmpty || currentAyah == null) return false;
    if (uiState.value.ayahRepeatCount <= 0) return false;
    if (uiState.value.repeatCount >= uiState.value.ayahRepeatCount) {
      return false;
    }

    return _handleAyahRepetition(timings, currentAyah);
  }

  Future<bool> _maybeRepeatAtAyahEnd({
    required List<VerseTimingEntity> timings,
    required int ayahNumber,
    required Duration position,
  }) async {
    final int repeatCount = uiState.value.repeatCount;
    final int ayahRepeatCount = uiState.value.ayahRepeatCount;

    if (ayahRepeatCount <= 0) return false;
    if (repeatCount >= ayahRepeatCount) return false;

    final int currentMillis = position.inMilliseconds;
    final VerseTimingEntity? currentVerse = _findTiming(timings, ayahNumber);
    if (currentVerse == null) return false;

    final VerseTimingEntity? nextVerse = _findTiming(timings, ayahNumber + 1);
    final int totalDurationMs = uiState.value.totalDuration.inMilliseconds;
    final int currentAyahEndTime = nextVerse?.time ?? totalDurationMs;

    if (currentAyahEndTime <= currentVerse.time) return false;

    final int ayahDuration = currentAyahEndTime - currentVerse.time;
    final int thresholdPosition =
        currentVerse.time + (ayahDuration * 950 ~/ 1000); // 95%
    final bool hasReachedNextAyah =
        currentMillis >= currentAyahEndTime - 100; // 100ms buffer

    final bool isAtAyahEnd =
        currentMillis >= thresholdPosition || hasReachedNextAyah;
    if (!isAtAyahEnd) return false;

    return _handleAyahRepetition(timings, ayahNumber);
  }

  VerseTimingEntity? _findTiming(List<VerseTimingEntity> timings, int ayah) {
    for (final timing in timings) {
      if (timing.ayah == ayah) return timing;
    }
    return null;
  }

  Future<bool> _handleAyahRepetition(
    List<VerseTimingEntity> timings,
    int currentAyahNumber,
  ) async {
    final int session = _playbackSession;
    final int repeatCount = uiState.value.repeatCount;
    final int ayahRepeatCount = uiState.value.ayahRepeatCount;

    final bool shouldRepeat =
        ayahRepeatCount > 0 && repeatCount < ayahRepeatCount;
    if (!shouldRepeat) {
      uiState.value = uiState.value.copyWith(isRepeating: false);
      return false;
    }

    final VerseTimingEntity? currentVerse = _findTiming(
      timings,
      currentAyahNumber,
    );
    if (currentVerse == null) {
      uiState.value = uiState.value.copyWith(
        repeatCount: 0,
        isRepeating: false,
      );
      return false;
    }

    _repeatSeekInProgress = true;
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      if (session != _playbackSession) return false;
      await _playerService.seek(Duration(milliseconds: currentVerse.time));
      await Future.delayed(const Duration(milliseconds: 50));
      if (session != _playbackSession) return false;
      await _playerService.resume();
    } catch (_) {
      uiState.value = uiState.value.copyWith(
        repeatCount: 0,
        isRepeating: false,
      );
      return false;
    } finally {
      _repeatSeekInProgress = false;
    }

    uiState.value = uiState.value.copyWith(
      repeatCount: repeatCount + 1,
      currentPosition: Duration(milliseconds: currentVerse.time),
      isRepeating: true,
      currentAyahIndex: currentAyahNumber,
    );
    _currentAyahController.add(currentAyahNumber);
    return true;
  }

  Future<void> _handlePlaybackComplete() async {
    _invalidatePendingPlayback();
    uiState.value = uiState.value.copyWith(
      isLoading: false,
      isPlaying: false,
      isPaused: false,
      showAudioPlayer: false,
      currentPosition: Duration.zero,
      totalDuration: Duration.zero,
      currentSurahId: null,
      currentAyahIndex: null,
      verseTimings: const [],
      repeatCount: 0,
      isRepeating: false,
    );
    _currentAyahController.add(null);
    try {
      await _playerService.stop();
    } catch (_) {
      // Ignore stop failures; UI state is already reset.
    }
  }

  /// Start playing surah audio
  Future<void> playSurahAudio(int surahId) async {
    _invalidatePendingPlayback();
    final int session = _playbackSession;
    try {
      uiState.value = uiState.value.copyWith(
        isLoading: true,
        showAudioPlayer: true,
        currentSurahId: surahId,
      );

      final reciter = uiState.value.selectedReciter;

      // Load verse timings for synchronized playback
      final verseTimings = await _repository.getVerseTimings(
        surahId,
        reciter.id,
      );
      if (session != _playbackSession) return;
      uiState.value = uiState.value.copyWith(verseTimings: verseTimings);

      // Check if audio is downloaded for offline playback
      if (!uiState.value.isOnlineStreaming) {
        final isDownloaded = await _repository.isSurahDownloaded(
          surahId,
          reciter.id,
        );
        if (session != _playbackSession) return;
        if (isDownloaded) {
          final localPath = await _repository.getLocalAudioPath(
            surahId,
            reciter.id,
          );
          if (session != _playbackSession) return;
          if (localPath != null) {
            await _playerService.playFromFile(
              localPath,
              title: 'Surah $surahId',
              artist: reciter.name,
            );
            return;
          }
        }
      }

      // Stream online
      final audioFile = await _repository.getAudioFile(surahId, reciter.id);
      if (session != _playbackSession) return;
      await _playerService.playFromUrl(
        audioFile.audioLink,
        title: 'Surah $surahId',
        artist: reciter.name,
      );

      // Set playback speed
      if (session != _playbackSession) return;
      await _playerService.setSpeed(uiState.value.playbackSpeed);
    } catch (e) {
      uiState.value = uiState.value.copyWith(
        isLoading: false,
        errorMessage: 'Failed to play audio: $e',
      );
    }
  }

  /// Pause audio playback
  Future<void> pauseAudio() async {
    await _playerService.pause();
  }

  /// Resume audio playback
  Future<void> resumeAudio() async {
    await _playerService.resume();
  }

  /// Stop audio and hide player
  Future<void> stopAudio() async {
    _invalidatePendingPlayback();
    await _playerService.stop();
    uiState.value = uiState.value.copyWith(
      showAudioPlayer: false,
      isPlaying: false,
      isPaused: false,
      currentPosition: Duration.zero,
      totalDuration: Duration.zero,
      currentSurahId: null,
      currentAyahIndex: null,
      verseTimings: const [],
      repeatCount: 0,
      isRepeating: false,
    );
    _currentAyahController.add(null);
  }

  /// Seek to position
  Future<void> seekTo(Duration position) async {
    await _playerService.seek(position);
  }

  /// Seek to specific percentage (0.0 - 1.0)
  Future<void> seekToPercent(double percent) async {
    final duration = uiState.value.totalDuration;
    final position = Duration(
      milliseconds: (duration.inMilliseconds * percent).round(),
    );
    await seekTo(position);
  }

  /// Seek to previous ayah
  Future<void> seekToPreviousAyah() async {
    final timings = uiState.value.verseTimings;
    if (timings.isEmpty) return;

    final currentPos = uiState.value.currentPosition.inMilliseconds;

    // Find the previous ayah
    for (int i = timings.length - 1; i >= 0; i--) {
      if (timings[i].time < currentPos - 1000) {
        // 1 second buffer
        await seekTo(Duration(milliseconds: timings[i].time));
        return;
      }
    }

    // Go to start
    await seekTo(Duration.zero);
  }

  /// Seek to next ayah
  Future<void> seekToNextAyah() async {
    final timings = uiState.value.verseTimings;
    if (timings.isEmpty) return;

    final currentPos = uiState.value.currentPosition.inMilliseconds;

    // Find the next ayah
    for (final timing in timings) {
      if (timing.time > currentPos + 500) {
        // 500ms buffer
        await seekTo(Duration(milliseconds: timing.time));
        return;
      }
    }
  }

  /// Toggle online/offline streaming
  void toggleOnlineStreaming() {
    uiState.value = uiState.value.copyWith(
      isOnlineStreaming: !uiState.value.isOnlineStreaming,
    );
  }

  /// Update selected reciter
  Future<void> selectReciter(ReciterEntity reciter) async {
    await _repository.saveSelectedReciter(reciter);
    uiState.value = uiState.value.copyWith(selectedReciter: reciter);
  }

  /// Update playback speed
  Future<void> setPlaybackSpeed(double speed) async {
    final clampedSpeed = speed.clamp(0.25, 2.0);
    uiState.value = uiState.value.copyWith(playbackSpeed: clampedSpeed);
    await _playerService.setSpeed(clampedSpeed);
  }

  /// Increment playback speed by 0.25
  Future<void> incrementPlaybackSpeed() async {
    final newSpeed = uiState.value.playbackSpeed + 0.25;
    await setPlaybackSpeed(newSpeed);
  }

  /// Decrement playback speed by 0.25
  Future<void> decrementPlaybackSpeed() async {
    final newSpeed = uiState.value.playbackSpeed - 0.25;
    await setPlaybackSpeed(newSpeed);
  }

  /// Update ayah repeat count
  void setAyahRepeatCount(int count) {
    final int ayahRepeatCount = count.clamp(0, 10);
    final int currentRepeatCount = uiState.value.repeatCount;
    final bool isCurrentlyRepeating = uiState.value.isRepeating;
    final bool isPlaying = uiState.value.isPlaying;

    int newRepeatCount = currentRepeatCount;
    bool newIsRepeating = isCurrentlyRepeating;

    if (isCurrentlyRepeating && isPlaying) {
      if (ayahRepeatCount == 0) {
        newRepeatCount = 0;
        newIsRepeating = false;
      } else if (currentRepeatCount >= ayahRepeatCount) {
        newRepeatCount = 0;
      }
    } else {
      newRepeatCount = 0;
      newIsRepeating = false;
    }

    uiState.value = uiState.value.copyWith(
      ayahRepeatCount: ayahRepeatCount,
      repeatCount: newRepeatCount,
      isRepeating: newIsRepeating,
    );
  }

  /// Update start surah/ayah selection
  void setStartSelection(int surahId, int ayahId) {
    uiState.value = uiState.value.copyWith(
      selectedStartSurahId: surahId,
      selectedStartAyahId: ayahId,
    );
  }

  /// Update end surah/ayah selection
  void setEndSelection(int surahId, int ayahId) {
    uiState.value = uiState.value.copyWith(
      selectedEndSurahId: surahId,
      selectedEndAyahId: ayahId,
    );
  }

  /// Get reciter name for display
  String getSelectedReciterName() => uiState.value.selectedReciter.name;

  /// Show audio player UI
  void showAudioPlayer() {
    uiState.value = uiState.value.copyWith(showAudioPlayer: true);
  }

  /// Hide audio player UI
  void hideAudioPlayer() {
    uiState.value = uiState.value.copyWith(showAudioPlayer: false);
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
    _currentAyahController.close();
    _playerService.dispose();
    super.onClose();
  }
}
