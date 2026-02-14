import 'package:equatable/equatable.dart';
import 'package:one_ummah/features/aamal/domain/enums/recurrence_type.dart';

/// Represents an aamal task that can be tracked
class AamalTaskEntity extends Equatable {
  final int id;
  final int categoryId;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final RecurrenceType recurrenceType;
  final bool isSystem;
  final bool isEnabled;
  final int sortOrder;
  final int? reminderHour;
  final int? reminderMinute;
  final bool reminderEnabled;

  const AamalTaskEntity({
    required this.id,
    required this.categoryId,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    this.recurrenceType = RecurrenceType.daily,
    this.isSystem = false,
    this.isEnabled = true,
    this.sortOrder = 0,
    this.reminderHour,
    this.reminderMinute,
    this.reminderEnabled = false,
  });

  /// Get the name based on the current language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  /// Get the description based on the current language code
  String? getDescription(String languageCode) {
    return languageCode == 'bn' ? descriptionBn : descriptionEn;
  }

  /// Check if the task has a reminder set
  bool get hasReminder =>
      reminderEnabled && reminderHour != null && reminderMinute != null;

  /// Check if the task has a description
  bool get hasDescription =>
      (descriptionEn != null && descriptionEn!.isNotEmpty) ||
      (descriptionBn != null && descriptionBn!.isNotEmpty);

  AamalTaskEntity copyWith({
    int? id,
    int? categoryId,
    String? nameEn,
    String? nameBn,
    String? descriptionEn,
    String? descriptionBn,
    String? imagePath,
    RecurrenceType? recurrenceType,
    bool? isSystem,
    bool? isEnabled,
    int? sortOrder,
    int? reminderHour,
    int? reminderMinute,
    bool? reminderEnabled,
  }) {
    return AamalTaskEntity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionBn: descriptionBn ?? this.descriptionBn,
      imagePath: imagePath ?? this.imagePath,
      recurrenceType: recurrenceType ?? this.recurrenceType,
      isSystem: isSystem ?? this.isSystem,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    );
  }

  @override
  List<Object?> get props => [
        id,
        categoryId,
        nameEn,
        nameBn,
        descriptionEn,
        descriptionBn,
        imagePath,
        recurrenceType,
        isSystem,
        isEnabled,
        sortOrder,
        reminderHour,
        reminderMinute,
        reminderEnabled,
      ];
}
