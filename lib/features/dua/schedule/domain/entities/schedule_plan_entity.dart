import 'package:equatable/equatable.dart';

class SchedulePlanEntity extends Equatable {
  final int? id;
  final String planName;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? duaCount;
  final bool notificationsEnabled;
  final int? reminderHour;
  final int? reminderMinute;
  final bool isRecurring;
  final List<int> recurringDays;
  final String? recurrencePattern;
  final DateTime? lastNotificationSent;
  final DateTime? nextNotificationDue;
  final int? notificationId;

  bool get hasNotification => notificationsEnabled;

  DateTime? get notificationTime {
    if (reminderHour != null && reminderMinute != null) {
      final now = DateTime.now();
      return DateTime(
        now.year,
        now.month,
        now.day,
        reminderHour!,
        reminderMinute!,
      );
    }
    return null;
  }

  bool get isActive => notificationsEnabled;

  const SchedulePlanEntity({
    this.id,
    required this.planName,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.duaCount,
    this.notificationsEnabled = false,
    this.reminderHour,
    this.reminderMinute,
    this.isRecurring = false,
    this.recurringDays = const [],
    this.recurrencePattern,
    this.lastNotificationSent,
    this.nextNotificationDue,
    this.notificationId,
  });

  @override
  List<Object?> get props => [
    id,
    planName,
    description,
    createdAt,
    updatedAt,
    duaCount,
    notificationsEnabled,
    reminderHour,
    reminderMinute,
    isRecurring,
    recurringDays,
    recurrencePattern,
    lastNotificationSent,
    nextNotificationDue,
    notificationId,
  ];

  SchedulePlanEntity copyWith({
    int? id,
    String? planName,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? duaCount,
    bool? notificationsEnabled,
    int? reminderHour,
    int? reminderMinute,
    bool? isRecurring,
    List<int>? recurringDays,
    String? recurrencePattern,
    DateTime? lastNotificationSent,
    DateTime? nextNotificationDue,
    int? notificationId,
  }) {
    return SchedulePlanEntity(
      id: id ?? this.id,
      planName: planName ?? this.planName,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      duaCount: duaCount ?? this.duaCount,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringDays: recurringDays ?? this.recurringDays,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      lastNotificationSent: lastNotificationSent ?? this.lastNotificationSent,
      nextNotificationDue: nextNotificationDue ?? this.nextNotificationDue,
      notificationId: notificationId ?? this.notificationId,
    );
  }
}
