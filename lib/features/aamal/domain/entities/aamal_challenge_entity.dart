import 'package:equatable/equatable.dart';

/// Represents an aamal challenge that users can join
class AamalChallengeEntity extends Equatable {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final int? durationDays;
  final int participantCount;
  final List<int> taskIds;
  final bool isActive;
  final bool isJoined;
  final DateTime? joinedAt;

  const AamalChallengeEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    this.durationDays,
    this.participantCount = 0,
    this.taskIds = const [],
    this.isActive = true,
    this.isJoined = false,
    this.joinedAt,
  });

  /// Get the name based on the current language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  /// Get the description based on the current language code
  String? getDescription(String languageCode) {
    return languageCode == 'bn' ? descriptionBn : descriptionEn;
  }

  /// Get the duration text based on duration days
  String get durationText {
    if (durationDays == null) {
      return 'Ongoing';
    }
    if (durationDays == 1) {
      return '1 day';
    }
    return '$durationDays days';
  }

  @override
  List<Object?> get props => [
        id,
        nameEn,
        nameBn,
        descriptionEn,
        descriptionBn,
        imagePath,
        durationDays,
        participantCount,
        taskIds,
        isActive,
        isJoined,
        joinedAt,
      ];
}
