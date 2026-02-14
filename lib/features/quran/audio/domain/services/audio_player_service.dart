import 'dart:async';

import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

/// Service that wraps just_audio for Quran audio playback
class AudioPlayerService {
  late final AudioPlayer _audioPlayer;
  bool _isDisposed = false;
  bool _isInitialized = false;

  // Stream controllers for state broadcast
  final StreamController<Duration> _durationStreamController =
      StreamController<Duration>.broadcast();
  final StreamController<Duration> _positionStreamController =
      StreamController<Duration>.broadcast();
  final StreamController<PlayerState> _playerStateStreamController =
      StreamController<PlayerState>.broadcast();
  final StreamController<int?> _currentIndexStreamController =
      StreamController<int?>.broadcast();

  // Public streams
  Stream<Duration> get durationStream => _durationStreamController.stream;
  Stream<Duration> get positionStream => _positionStreamController.stream;
  Stream<PlayerState> get playerStateStream =>
      _playerStateStreamController.stream;
  Stream<int?> get currentIndexStream => _currentIndexStreamController.stream;

  // Direct access to player
  AudioPlayer get player => _audioPlayer;

  /// Initialize the audio player service
  Future<void> initialize() async {
    if (_isInitialized) return;

    _audioPlayer = AudioPlayer();
    _isInitialized = true;
    _setupListeners();
  }

  void _setupListeners() {
    // Forward duration changes
    _audioPlayer.durationStream.listen((duration) {
      if (!_isDisposed) {
        _durationStreamController.add(duration ?? Duration.zero);
      }
    });

    // Forward position changes
    _audioPlayer.positionStream.listen((position) {
      if (!_isDisposed) {
        _positionStreamController.add(position);
      }
    });

    // Forward player state changes
    _audioPlayer.playerStateStream.listen((state) {
      if (!_isDisposed) {
        _playerStateStreamController.add(state);
      }
    });

    // Forward current index changes
    _audioPlayer.currentIndexStream.listen((index) {
      if (!_isDisposed) {
        _currentIndexStreamController.add(index);
      }
    });
  }

  /// Check if player is disposed
  bool get isDisposed => _isDisposed;

  /// Check if player is playing
  bool get isPlaying => _audioPlayer.playing;

  /// Get current position
  Duration get position => _audioPlayer.position;

  /// Get current duration
  Duration? get duration => _audioPlayer.duration;

  /// Get current index in playlist
  int? get currentIndex => _audioPlayer.currentIndex;

  /// Get processing state
  ProcessingState get processingState => _audioPlayer.processingState;

  /// Play single audio from URL (online streaming)
  Future<void> playFromUrl(
    String url, {
    String? title,
    String? album,
    String? artist,
    String? artworkUrl,
  }) async {
    _checkDisposed();

    final mediaItem = MediaItem(
      id: url,
      title: title ?? 'Quran Audio',
      album: album ?? 'One Ummah',
      artist: artist,
      artUri: artworkUrl != null ? Uri.parse(artworkUrl) : null,
    );

    final source = AudioSource.uri(Uri.parse(url), tag: mediaItem);

    await _audioPlayer.setAudioSource(source);
    await _audioPlayer.play();
  }

  /// Play single audio from local file
  Future<void> playFromFile(
    String filePath, {
    String? title,
    String? album,
    String? artist,
    String? artworkUrl,
  }) async {
    _checkDisposed();

    final mediaItem = MediaItem(
      id: filePath,
      title: title ?? 'Quran Audio',
      album: album ?? 'One Ummah',
      artist: artist,
      artUri: artworkUrl != null ? Uri.parse(artworkUrl) : null,
    );

    final source = ProgressiveAudioSource(Uri.file(filePath), tag: mediaItem);

    await _audioPlayer.setAudioSource(source);
    await _audioPlayer.play();
  }

  /// Set up playlist for continuous playback
  Future<void> setPlaylist(
    List<AudioSource> sources, {
    int initialIndex = 0,
  }) async {
    _checkDisposed();

    await _audioPlayer.setAudioSources(sources, initialIndex: initialIndex);
  }

  /// Start playlist playback
  Future<void> play() async {
    _checkDisposed();
    await _audioPlayer.play();
  }

  /// Pause playback
  Future<void> pause() async {
    _checkDisposed();
    await _audioPlayer.pause();
  }

  /// Resume playback
  Future<void> resume() async {
    _checkDisposed();
    await _audioPlayer.play();
  }

  /// Stop playback and reset
  Future<void> stop() async {
    _checkDisposed();
    await _audioPlayer.stop();
    await _audioPlayer.seek(Duration.zero);
  }

  /// Seek to position
  Future<void> seek(Duration position) async {
    _checkDisposed();
    await _audioPlayer.seek(position);
  }

  /// Seek to specific index in playlist
  Future<void> seekToIndex(int index) async {
    _checkDisposed();
    await _audioPlayer.seek(Duration.zero, index: index);
  }

  /// Seek to next item in playlist
  Future<void> seekToNext() async {
    _checkDisposed();
    await _audioPlayer.seekToNext();
  }

  /// Seek to previous item in playlist
  Future<void> seekToPrevious() async {
    _checkDisposed();
    await _audioPlayer.seekToPrevious();
  }

  /// Set playback speed (0.25 to 2.0)
  Future<void> setSpeed(double speed) async {
    _checkDisposed();
    await _audioPlayer.setSpeed(speed.clamp(0.25, 2.0));
  }

  /// Set volume (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    _checkDisposed();
    await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
  }

  /// Set loop mode
  Future<void> setLoopMode(LoopMode mode) async {
    _checkDisposed();
    await _audioPlayer.setLoopMode(mode);
  }

  /// Create audio source from URL with metadata
  AudioSource createUrlSource(
    String url, {
    String? id,
    String? title,
    String? album,
    String? artist,
  }) {
    final mediaItem = MediaItem(
      id: id ?? url,
      title: title ?? 'Quran Audio',
      album: album ?? 'One Ummah',
      artist: artist,
    );

    return AudioSource.uri(Uri.parse(url), tag: mediaItem);
  }

  /// Create audio source from file with metadata
  AudioSource createFileSource(
    String filePath, {
    String? id,
    String? title,
    String? album,
    String? artist,
  }) {
    final mediaItem = MediaItem(
      id: id ?? filePath,
      title: title ?? 'Quran Audio',
      album: album ?? 'One Ummah',
      artist: artist,
    );

    return ProgressiveAudioSource(Uri.file(filePath), tag: mediaItem);
  }

  void _checkDisposed() {
    if (_isDisposed) {
      throw StateError('AudioPlayerService has been disposed');
    }
  }

  /// Dispose the service
  Future<void> dispose() async {
    if (_isDisposed) return;

    _isDisposed = true;

    await _audioPlayer.dispose();

    await _durationStreamController.close();
    await _positionStreamController.close();
    await _playerStateStreamController.close();
    await _currentIndexStreamController.close();
  }
}
