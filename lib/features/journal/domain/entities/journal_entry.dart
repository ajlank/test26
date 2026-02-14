import 'package:equatable/equatable.dart';

import 'emotion.dart';
import 'prayer.dart';

/// Represents a single journal entry for a specific date
class JournalEntry extends Equatable {
  /// Maximum character length for reflections
  static const int maxReflectionsLength = 5000;

  /// Unique identifier for the journal entry
  final String id;

  /// The date of this journal entry
  final DateTime date;

  /// Personal reflections text (up to 5000 characters)
  final String? reflections;

  /// List of emotions/feelings for this day
  final List<Emotion> emotions;

  /// Path to an optional photo attachment
  final String? photoPath;

  /// List of completed daily prayers (Fajr, Dhuhr, Asr, Maghrib, Isha)
  final List<Prayer> completedPrayers;

  /// Whether Tahajjud prayer was performed
  final bool tahajjudPrayer;

  /// Whether Witr prayer was performed
  final bool witrPrayer;

  /// Whether the user fasted on this day
  final bool didFast;

  /// List of completed Sunnah item IDs for this day
  final List<String> completedSunnah;

  /// List of completed Sadaqah item IDs for this day
  final List<String> completedSadaqah;

  const JournalEntry({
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

  /// Creates an empty journal entry for a specific date
  factory JournalEntry.empty({
    required String id,
    required DateTime date,
  }) {
    return JournalEntry(
      id: id,
      date: date,
    );
  }

  /// Generates a unique ID based on the date (YYYYMMDD format)
  static String generateId(DateTime date) {
    return '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}';
  }

  /// Creates a unique date key for comparison (YYYYMMDD format)
  int get dateKey {
    return date.year * 10000 + date.month * 100 + date.day;
  }

  /// Checks if the entry has any content
  bool get hasContent {
    return (reflections != null && reflections!.isNotEmpty) ||
        emotions.isNotEmpty ||
        photoPath != null ||
        completedPrayers.isNotEmpty ||
        tahajjudPrayer ||
        witrPrayer ||
        didFast ||
        completedSunnah.isNotEmpty ||
        completedSadaqah.isNotEmpty;
  }

  /// Checks if all five daily prayers are completed
  bool get allDailyPrayersCompleted {
    return completedPrayers.length == Prayer.values.length;
  }

  /// Returns the count of completed prayers (including Tahajjud and Witr)
  int get totalPrayersCompleted {
    int count = completedPrayers.length;
    if (tahajjudPrayer) count++;
    if (witrPrayer) count++;
    return count;
  }

  /// Creates a copy of this entry with updated fields
  JournalEntry copyWith({
    String? id,
    DateTime? date,
    String? reflections,
    List<Emotion>? emotions,
    String? photoPath,
    List<Prayer>? completedPrayers,
    bool? tahajjudPrayer,
    bool? witrPrayer,
    bool? didFast,
    List<String>? completedSunnah,
    List<String>? completedSadaqah,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      reflections: reflections ?? this.reflections,
      emotions: emotions ?? this.emotions,
      photoPath: photoPath ?? this.photoPath,
      completedPrayers: completedPrayers ?? this.completedPrayers,
      tahajjudPrayer: tahajjudPrayer ?? this.tahajjudPrayer,
      witrPrayer: witrPrayer ?? this.witrPrayer,
      didFast: didFast ?? this.didFast,
      completedSunnah: completedSunnah ?? this.completedSunnah,
      completedSadaqah: completedSadaqah ?? this.completedSadaqah,
    );
  }

  /// Creates a copy with cleared reflections
  JournalEntry clearReflections() {
    return copyWith(reflections: null);
  }

  /// Creates a copy with cleared photo
  JournalEntry clearPhoto() {
    return copyWith(photoPath: null);
  }

  @override
  List<Object?> get props => [
        id,
        date,
        reflections,
        emotions,
        photoPath,
        completedPrayers,
        tahajjudPrayer,
        witrPrayer,
        didFast,
        completedSunnah,
        completedSadaqah,
      ];
}
