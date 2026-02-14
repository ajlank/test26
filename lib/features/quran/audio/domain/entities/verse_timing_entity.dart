import 'package:equatable/equatable.dart';

/// Entity representing verse timing data for synchronized playback
class VerseTimingEntity extends Equatable {
  final int reciterId;
  final int surahId;
  final int ayah;

  /// Time in milliseconds when this ayah starts
  final int time;

  /// Optional word-by-word timing data (JSON string)
  final String? words;

  const VerseTimingEntity({
    required this.reciterId,
    required this.surahId,
    required this.ayah,
    required this.time,
    this.words,
  });

  /// Creates a copy with optional field overrides
  VerseTimingEntity copyWith({
    int? reciterId,
    int? surahId,
    int? ayah,
    int? time,
    String? words,
  }) {
    return VerseTimingEntity(
      reciterId: reciterId ?? this.reciterId,
      surahId: surahId ?? this.surahId,
      ayah: ayah ?? this.ayah,
      time: time ?? this.time,
      words: words ?? this.words,
    );
  }

  /// Convert time to Duration
  Duration get timeDuration => Duration(milliseconds: time);

  @override
  List<Object?> get props => [reciterId, surahId, ayah, time, words];

  @override
  String toString() =>
      'VerseTimingEntity(surahId: $surahId, ayah: $ayah, time: ${time}ms)';
}
