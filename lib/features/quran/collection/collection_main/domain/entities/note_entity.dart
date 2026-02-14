import 'package:equatable/equatable.dart';

/// Entity representing a note on an ayah
class NoteEntity extends Equatable {
  /// Unique identifier
  final int id;

  /// Surah number (1-indexed)
  final int surahId;

  /// Ayah number (1-indexed)
  final int ayahNumber;

  /// Note title
  final String title;

  /// Note content
  final String content;

  /// Note color as hex string (e.g., "#66BB6A")
  final String color;

  /// Creation timestamp
  final DateTime createdAt;

  /// Last update timestamp
  final DateTime updatedAt;

  const NoteEntity({
    required this.id,
    required this.surahId,
    required this.ayahNumber,
    required this.title,
    required this.content,
    required this.color,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NoteEntity.fromJson(Map<String, dynamic> json) {
    // Handle both snake_case and camelCase field names for backwards compatibility
    final int surahId =
        json['surah_id'] as int? ?? json['surahId'] as int? ?? 1;
    final int ayahNumber =
        json['ayah_number'] as int? ?? json['ayahNumber'] as int? ?? 1;

    // Handle both string and int formats for dates
    DateTime parseDateTime(String snakeKey, String camelKey) {
      final dynamic value = json[snakeKey] ?? json[camelKey];
      if (value == null) return DateTime.now();
      if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
      if (value is String) return DateTime.parse(value);
      return DateTime.now();
    }

    return NoteEntity(
      id: (json['id'] as int?) ?? -1,
      surahId: surahId,
      ayahNumber: ayahNumber,
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      color: json['color'] as String? ?? '#66BB6A',
      createdAt: parseDateTime('created_at', 'createdAt'),
      updatedAt: parseDateTime('updated_at', 'updatedAt'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surah_id': surahId,
      'ayah_number': ayahNumber,
      'title': title,
      'content': content,
      'color': color,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  NoteEntity copyWith({
    int? id,
    int? surahId,
    int? ayahNumber,
    String? title,
    String? content,
    String? color,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NoteEntity(
      id: id ?? this.id,
      surahId: surahId ?? this.surahId,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      title: title ?? this.title,
      content: content ?? this.content,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        surahId,
        ayahNumber,
        title,
        content,
        color,
        createdAt,
        updatedAt,
      ];
}
