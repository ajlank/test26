import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/hajj_videos/presentation/presenter/hajj_videos_ui_state.dart';
import 'package:video_player/video_player.dart';

/// Presenter for Hajj Videos screen.
///
/// Manages the state and business logic for the Hajj videos page,
/// including video player controller and playback state.
class HajjVideosPresenter extends BasePresenter<HajjVideosUiState>
    with CommonPresenterMixin<HajjVideosUiState> {
  // VideoPlayerController instance
  VideoPlayerController? _videoController;

  // UI State
  @override
  final Obs<HajjVideosUiState> uiState = Obs<HajjVideosUiState>(
    HajjVideosUiState.initial(),
  );

  // Current State Getter
  @override
  HajjVideosUiState get currentUiState => uiState.value;

  // Getters for controller
  VideoPlayerController? get videoController => _videoController;
  bool get isVideoInitialized => _videoController?.value.isInitialized ?? false;

  /// Initialize video player with the provided URL
  Future<void> initializeVideo({String? videoUrl}) async {
    try {
      // Dispose existing controller if any
      await _disposeVideoController();

      // Using a sample video for demonstration if no URL is provided
      final String url =
          videoUrl ??
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';

      _videoController = VideoPlayerController.networkUrl(Uri.parse(url));

      await _videoController!.initialize();

      // Update UI state after initialization
      uiState.value = uiState.value.copyWith(
        duration: _videoController!.value.duration.inMilliseconds.toDouble(),
        errorMessage: null,
      );

      // Add listener to track video progress
      _videoController!.addListener(_onVideoProgressChanged);
    } catch (error) {
      uiState.value = uiState.value.copyWith(
        errorMessage: 'Failed to load video: $error',
      );
    }
  }

  /// Toggle play/pause state
  void togglePlayPause() {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return;
    }

    if (_videoController!.value.isPlaying) {
      _videoController!.pause();
    } else {
      _videoController!.play();
    }

    uiState.value = uiState.value.copyWith(
      isPlaying: _videoController!.value.isPlaying,
    );
  }

  /// Seek to a specific position in the video
  void seekTo(Duration position) {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return;
    }

    _videoController!.seekTo(position);
  }

  /// Internal listener for video progress changes
  void _onVideoProgressChanged() {
    if (_videoController == null || isClosed) {
      return;
    }

    final VideoPlayerValue value = _videoController!.value;

    uiState.value = uiState.value.copyWith(
      isPlaying: value.isPlaying,
      currentPosition: value.position.inMilliseconds.toDouble(),
      duration: value.duration.inMilliseconds.toDouble(),
    );
  }

  /// Dispose video controller
  Future<void> _disposeVideoController() async {
    if (_videoController != null) {
      _videoController!.removeListener(_onVideoProgressChanged);
      await _videoController!.dispose();
      _videoController = null;
    }
  }

  @override
  void onClose() {
    _disposeVideoController();
    super.onClose();
  }
}
