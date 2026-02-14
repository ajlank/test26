import 'dart:convert';

import 'package:one_ummah/data/service/user_data_database/user_data_database.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_task_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_category_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_completion_entity.dart';
import 'package:one_ummah/features/aamal/domain/entities/aamal_challenge_entity.dart';
import 'package:one_ummah/features/aamal/domain/enums/completion_status.dart';
import 'package:one_ummah/features/aamal/domain/enums/recurrence_type.dart';

/// Mappers for converting database data classes to domain entities
class AamalMappers {
  /// Convert AamalCategoryData to AamalCategoryEntity
  static AamalCategoryEntity categoryFromData(AamalCategoryData data) {
    return AamalCategoryEntity(
      id: data.id,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      icon: data.icon,
      colorValue: data.colorValue,
      sortOrder: data.sortOrder,
      isSystem: data.isSystem,
    );
  }

  /// Convert AamalTaskData to AamalTaskEntity
  static AamalTaskEntity taskFromData(AamalTaskData data) {
    return AamalTaskEntity(
      id: data.id,
      categoryId: data.categoryId ?? 0,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      descriptionEn: data.descriptionEn,
      descriptionBn: data.descriptionBn,
      imagePath: data.imagePath,
      recurrenceType: RecurrenceType.fromInt(data.recurrenceType),
      isSystem: data.isSystem,
      isEnabled: data.isEnabled,
      sortOrder: data.sortOrder,
      reminderHour: data.reminderHour,
      reminderMinute: data.reminderMinute,
      reminderEnabled: data.reminderEnabled,
    );
  }

  /// Convert AamalCompletionData to AamalCompletionEntity
  static AamalCompletionEntity completionFromData(AamalCompletionData data) {
    return AamalCompletionEntity(
      id: data.id,
      taskId: data.taskId,
      dateKey: data.dateKey,
      status: CompletionStatus.fromInt(data.status),
      completedAt: data.completedAt,
    );
  }

  /// Convert AamalChallengeData to AamalChallengeEntity
  ///
  /// The [isJoined] and [joinedAt] parameters are used to indicate
  /// whether the user has joined the challenge and when they joined.
  static AamalChallengeEntity challengeFromData(
    AamalChallengeData data, {
    bool isJoined = false,
    DateTime? joinedAt,
  }) {
    List<int> taskIds = [];
    if (data.taskIds != null && data.taskIds!.isNotEmpty) {
      try {
        taskIds = (jsonDecode(data.taskIds!) as List).cast<int>();
      } catch (_) {
        // If parsing fails, return empty list
      }
    }

    return AamalChallengeEntity(
      id: data.id,
      nameEn: data.nameEn,
      nameBn: data.nameBn,
      descriptionEn: data.descriptionEn,
      descriptionBn: data.descriptionBn,
      imagePath: data.imagePath,
      durationDays: data.durationDays,
      participantCount: data.participantCount,
      taskIds: taskIds,
      isActive: data.isActive,
      isJoined: isJoined,
      joinedAt: joinedAt,
    );
  }
}
