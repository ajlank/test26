import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/verse_timing_entity.dart';

/// UI state for audio playback
class AudioUIState extends BaseUiState {
  final bool isPlaying;
  final bool isPaused;
  final bool isOnlineStreaming;
  final Duration currentPosition;
  final Duration totalDuration;
  final int? currentSurahId;
  final int? currentAyahIndex;
  final ReciterEntity selectedReciter;
  final List<VerseTimingEntity> verseTimings;
  final double playbackSpeed;
  final int ayahRepeatCount;
  final int repeatCount;
  final bool isRepeating;
  final bool showAudioPlayer;
  final String? errorMessage;

  // Selection for start/end surah and ayah
  final int selectedStartSurahId;
  final int selectedStartAyahId;
  final int selectedEndSurahId;
  final int selectedEndAyahId;

  const AudioUIState({
    super.isLoading = false,
    super.userMessage,
    this.isPlaying = false,
    this.isPaused = false,
    this.isOnlineStreaming = true,
    this.currentPosition = Duration.zero,
    this.totalDuration = Duration.zero,
    this.currentSurahId,
    this.currentAyahIndex,
    required this.selectedReciter,
    this.verseTimings = const [],
    this.playbackSpeed = 1.0,
    this.ayahRepeatCount = 0,
    this.repeatCount = 0,
    this.isRepeating = false,
    this.showAudioPlayer = false,
    this.errorMessage,
    this.selectedStartSurahId = 1,
    this.selectedStartAyahId = 1,
    this.selectedEndSurahId = 1,
    this.selectedEndAyahId = 7,
  });

  /// Create empty/initial state
  factory AudioUIState.initial(ReciterEntity reciter) =>
      AudioUIState(selectedReciter: reciter);

  /// Progress as a value between 0.0 and 1.0
  double get progress {
    if (totalDuration.inMilliseconds == 0) return 0.0;
    return currentPosition.inMilliseconds / totalDuration.inMilliseconds;
  }

  /// Get current ayah based on position and verse timings
  int? getCurrentAyah() {
    if (verseTimings.isEmpty) return null;

    final posMs = currentPosition.inMilliseconds;

    // Find the verse timing that matches current position
    for (int i = verseTimings.length - 1; i >= 0; i--) {
      if (posMs >= verseTimings[i].time) {
        return verseTimings[i].ayah;
      }
    }

    return verseTimings.first.ayah;
  }

  @override
  AudioUIState copyWith({
    bool? isLoading,
    String? userMessage,
    bool? isPlaying,
    bool? isPaused,
    bool? isOnlineStreaming,
    Duration? currentPosition,
    Duration? totalDuration,
    int? currentSurahId,
    int? currentAyahIndex,
    ReciterEntity? selectedReciter,
    List<VerseTimingEntity>? verseTimings,
    double? playbackSpeed,
    int? ayahRepeatCount,
    int? repeatCount,
    bool? isRepeating,
    bool? showAudioPlayer,
    String? errorMessage,
    int? selectedStartSurahId,
    int? selectedStartAyahId,
    int? selectedEndSurahId,
    int? selectedEndAyahId,
  }) {
    return AudioUIState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      isPlaying: isPlaying ?? this.isPlaying,
      isPaused: isPaused ?? this.isPaused,
      isOnlineStreaming: isOnlineStreaming ?? this.isOnlineStreaming,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
      currentSurahId: currentSurahId ?? this.currentSurahId,
      currentAyahIndex: currentAyahIndex ?? this.currentAyahIndex,
      selectedReciter: selectedReciter ?? this.selectedReciter,
      verseTimings: verseTimings ?? this.verseTimings,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      ayahRepeatCount: ayahRepeatCount ?? this.ayahRepeatCount,
      repeatCount: repeatCount ?? this.repeatCount,
      isRepeating: isRepeating ?? this.isRepeating,
      showAudioPlayer: showAudioPlayer ?? this.showAudioPlayer,
      errorMessage: errorMessage,
      selectedStartSurahId: selectedStartSurahId ?? this.selectedStartSurahId,
      selectedStartAyahId: selectedStartAyahId ?? this.selectedStartAyahId,
      selectedEndSurahId: selectedEndSurahId ?? this.selectedEndSurahId,
      selectedEndAyahId: selectedEndAyahId ?? this.selectedEndAyahId,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    isPlaying,
    isPaused,
    isOnlineStreaming,
    currentPosition,
    totalDuration,
    currentSurahId,
    currentAyahIndex,
    selectedReciter,
    verseTimings,
    playbackSpeed,
    ayahRepeatCount,
    repeatCount,
    isRepeating,
    showAudioPlayer,
    errorMessage,
    selectedStartSurahId,
    selectedStartAyahId,
    selectedEndSurahId,
    selectedEndAyahId,
  ];
}
