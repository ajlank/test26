import 'package:one_ummah/features/journal/domain/entities/emotion.dart';
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/entities/prayer.dart';

/// Model class for JournalEntry with JSON serialization support
class JournalEntryModel {
  final String id;
  final DateTime date;
  final String? reflections;
  final List<String> emotions;
  final String? photoPath;
  final List<String> completedPrayers;
  final bool tahajjudPrayer;
  final bool witrPrayer;
  final bool didFast;
  final List<String> completedSunnah;
  final List<String> completedSadaqah;

  const JournalEntryModel({
    required this.id,
    required this.date,
    this.reflections,
    this.emotions = const [],
    this.photoPath,
    this.completedPrayers = const [],
    this.tahajjudPrayer = false,
    this.witrPrayer = false,
    this.didFast = false,
    this.completedSunnah = const [],
    this.completedSadaqah = const [],
  });

  /// Creates a JournalEntryModel from JSON map
  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      reflections: json['reflections'] as String?,
      emotions: (json['emotions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      photoPath: json['photoPath'] as String?,
      completedPrayers: (json['completedPrayers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      tahajjudPrayer: json['tahajjudPrayer'] as bool? ?? false,
      witrPrayer: json['witrPrayer'] as bool? ?? false,
      didFast: json['didFast'] as bool? ?? false,
      completedSunnah: (json['completedSunnah'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      completedSadaqah: (json['completedSadaqah'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }

  /// Converts this model to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'reflections': reflections,
      'emotions': emotions,
      'photoPath': photoPath,
      'completedPrayers': completedPrayers,
      'tahajjudPrayer': tahajjudPrayer,
      'witrPrayer': witrPrayer,
      'didFast': didFast,
      'completedSunnah': completedSunnah,
      'completedSadaqah': completedSadaqah,
    };
  }

  /// Creates a JournalEntryModel from a JournalEntry entity
  factory JournalEntryModel.fromEntity(JournalEntry entity) {
    return JournalEntryModel(
      id: entity.id,
      date: entity.date,
      reflections: entity.reflections,
      emotions: entity.emotions.map((e) => e.name).toList(),
      photoPath: entity.photoPath,
      completedPrayers: entity.completedPrayers.map((p) => p.name).toList(),
      tahajjudPrayer: entity.tahajjudPrayer,
      witrPrayer: entity.witrPrayer,
      didFast: entity.didFast,
      completedSunnah: entity.completedSunnah,
      completedSadaqah: entity.completedSadaqah,
    );
  }

  /// Converts this model to a JournalEntry entity
  JournalEntry toEntity() {
    return JournalEntry(
      id: id,
      date: date,
      reflections: reflections,
      emotions: emotions
          .map((name) => _parseEmotion(name))
          .whereType<Emotion>()
          .toList(),
      photoPath: photoPath,
      completedPrayers: completedPrayers
          .map((name) => _parsePrayer(name))
          .whereType<Prayer>()
          .toList(),
      tahajjudPrayer: tahajjudPrayer,
      witrPrayer: witrPrayer,
      didFast: didFast,
      completedSunnah: completedSunnah,
      completedSadaqah: completedSadaqah,
    );
  }

  /// Parse emotion name to Emotion enum
  static Emotion? _parseEmotion(String name) {
    try {
      return Emotion.values.firstWhere(
        (e) => e.name == name,
      );
    } catch (_) {
      return null;
    }
  }

  /// Parse prayer name to Prayer enum
  static Prayer? _parsePrayer(String name) {
    try {
      return Prayer.values.firstWhere(
        (p) => p.name == name,
      );
    } catch (_) {
      return null;
    }
  }
}
