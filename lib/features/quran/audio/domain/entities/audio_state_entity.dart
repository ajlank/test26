import 'package:equatable/equatable.dart';

/// Represents the current state of audio playback
enum AudioPlaybackState { idle, loading, playing, paused, completed, error }

/// Entity representing the current audio player state
class AudioStateEntity extends Equatable {
  final AudioPlaybackState playbackState;
  final Duration currentPosition;
  final Duration totalDuration;
  final int? currentSurahId;
  final int? currentAyahIndex;
  final double playbackSpeed;
  final bool isOnlineStreaming;
  final String? errorMessage;

  const AudioStateEntity({
    this.playbackState = AudioPlaybackState.idle,
    this.currentPosition = Duration.zero,
    this.totalDuration = Duration.zero,
    this.currentSurahId,
    this.currentAyahIndex,
    this.playbackSpeed = 1.0,
    this.isOnlineStreaming = true,
    this.errorMessage,
  });

  /// Creates an empty/initial state
  factory AudioStateEntity.initial() => const AudioStateEntity();

  /// Creates a copy with optional field overrides
  AudioStateEntity copyWith({
    AudioPlaybackState? playbackState,
    Duration? currentPosition,
    Duration? totalDuration,
    int? currentSurahId,
    int? currentAyahIndex,
    double? playbackSpeed,
    bool? isOnlineStreaming,
    String? errorMessage,
  }) {
    return AudioStateEntity(
      playbackState: playbackState ?? this.playbackState,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
      currentSurahId: currentSurahId ?? this.currentSurahId,
      currentAyahIndex: currentAyahIndex ?? this.currentAyahIndex,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      isOnlineStreaming: isOnlineStreaming ?? this.isOnlineStreaming,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  /// Convenience getters
  bool get isPlaying => playbackState == AudioPlaybackState.playing;
  bool get isPaused => playbackState == AudioPlaybackState.paused;
  bool get isLoading => playbackState == AudioPlaybackState.loading;
  bool get isIdle => playbackState == AudioPlaybackState.idle;
  bool get hasError => playbackState == AudioPlaybackState.error;
  bool get isCompleted => playbackState == AudioPlaybackState.completed;

  /// Progress as a value between 0.0 and 1.0
  double get progress {
    if (totalDuration.inMilliseconds == 0) return 0.0;
    return currentPosition.inMilliseconds / totalDuration.inMilliseconds;
  }

  @override
  List<Object?> get props => [
    playbackState,
    currentPosition,
    totalDuration,
    currentSurahId,
    currentAyahIndex,
    playbackSpeed,
    isOnlineStreaming,
    errorMessage,
  ];
}
