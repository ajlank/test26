import 'package:equatable/equatable.dart';

/// Entity representing an audio file for a surah recitation
class AudioFileEntity extends Equatable {
  final int reciterId;
  final int surahId;
  final String audioLink;

  const AudioFileEntity({
    required this.reciterId,
    required this.surahId,
    required this.audioLink,
  });

  /// Creates a copy with optional field overrides
  AudioFileEntity copyWith({int? reciterId, int? surahId, String? audioLink}) {
    return AudioFileEntity(
      reciterId: reciterId ?? this.reciterId,
      surahId: surahId ?? this.surahId,
      audioLink: audioLink ?? this.audioLink,
    );
  }

  @override
  List<Object?> get props => [reciterId, surahId, audioLink];

  @override
  String toString() =>
      'AudioFileEntity(reciterId: $reciterId, surahId: $surahId)';
}
