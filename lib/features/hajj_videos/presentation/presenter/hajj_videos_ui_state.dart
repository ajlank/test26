import 'package:one_ummah/core/base/base_ui_state.dart';

/// UI State for Hajj Videos screen.
///
/// Manages the state for displaying hajj video content including
/// video list, loading states, and user interactions.
class HajjVideosUiState extends BaseUiState {
  final String topTitle;
  final String videoTitle;
  final String liveTitle;
  final String timerTitle;
  final int videoCount;

  final bool isPlaying;
  final double currentPosition;
  final double duration;
  final String? errorMessage;

  const HajjVideosUiState({
    super.isLoading = false,
    super.userMessage,
    this.topTitle = 'Hajj Videos',
    this.videoTitle = '',
    this.liveTitle = 'live',
    this.timerTitle = '52:25:00',
    this.videoCount = 6,
    this.isPlaying = false,
    this.currentPosition = 0.0,
    this.duration = 100.0,
    this.errorMessage,
  });

  factory HajjVideosUiState.initial() {
    return const HajjVideosUiState(
      isLoading: false,
      topTitle: '',
      videoTitle:
          'Card widget that displays a video thumbnail and its title underneath.',
      liveTitle: 'live',
      timerTitle: '52:25:00',
      videoCount: 6,
    );
  }

  @override
  HajjVideosUiState copyWith({
    bool? isLoading,
    String? userMessage,
    String? topTitle,
    String? videoTitle,
    String? liveTitle,
    String? timerTitle,
    int? videoCount,
    bool? isPlaying,
    double? currentPosition,
    double? duration,
    String? errorMessage,
  }) {
    return HajjVideosUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      topTitle: topTitle ?? this.topTitle,
      videoTitle: videoTitle ?? this.videoTitle,
      liveTitle: liveTitle ?? this.liveTitle,
      timerTitle: timerTitle ?? this.timerTitle,
      videoCount: videoCount ?? this.videoCount,
      isPlaying: isPlaying ?? this.isPlaying,
      currentPosition: currentPosition ?? this.currentPosition,
      duration: duration ?? this.duration,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    topTitle,
    videoTitle,
    liveTitle,
    timerTitle,
    videoCount,
    isPlaying,
    currentPosition,
    duration,
    errorMessage,
  ];
}
