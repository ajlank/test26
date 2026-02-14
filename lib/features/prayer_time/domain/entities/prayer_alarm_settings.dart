import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';

/// Notification sound options for prayer alarms
enum NotificationSound {
  adhanMadina('Adhan (Madina)', 'adhan_madina'),
  adhanMakkah('Adhan (Makkah)', 'adhan_makkah'),
  adhanMishary('Adhan (Mishary)', 'adhan_mishary'),
  adhanFajr('Adhan (Fajr)', 'adhan_fajr'),
  beep('Beep', 'beep'),
  silent('Silent', 'silent');

  final String displayName;
  final String soundKey;

  const NotificationSound(this.displayName, this.soundKey);

  /// Returns the sound source path for AwesomeNotifications
  /// Android: resource://raw/sound_name
  /// iOS: sound_name (file in Runner bundle)
  String? get soundSource {
    if (this == NotificationSound.silent) return null;
    return 'resource://raw/$soundKey';
  }

  static NotificationSound fromSoundKey(String key) {
    return NotificationSound.values.firstWhere(
      (e) => e.soundKey == key,
      orElse: () => NotificationSound.adhanMadina,
    );
  }
}

/// Pre-adhan reminder options
enum PreAdhanReminder {
  none('None', 0),
  fiveMinutes('5 minutes', 5),
  tenMinutes('10 minutes', 10),
  fifteenMinutes('15 minutes', 15),
  thirtyMinutes('30 minutes', 30);

  final String displayName;
  final int minutes;

  const PreAdhanReminder(this.displayName, this.minutes);

  static PreAdhanReminder fromMinutes(int minutes) {
    return PreAdhanReminder.values.firstWhere(
      (e) => e.minutes == minutes,
      orElse: () => PreAdhanReminder.none,
    );
  }
}

/// Settings for a single prayer alarm
class PrayerAlarmSettings extends Equatable {
  final PrayerType prayerType;
  final bool isEnabled;
  final Set<int> repeatDays; // 0 = Sunday, 1 = Monday, ... 6 = Saturday
  final NotificationSound notificationSound;
  final PreAdhanReminder preAdhanReminder;

  const PrayerAlarmSettings({
    required this.prayerType,
    this.isEnabled = false,
    this.repeatDays = const {0, 1, 2, 3, 4, 5, 6}, // Everyday by default
    this.notificationSound = NotificationSound.adhanMadina,
    this.preAdhanReminder = PreAdhanReminder.none,
  });

  /// Check if alarm is set for everyday
  bool get isEveryday => repeatDays.length == 7;

  /// Get display string for repeat days
  String get repeatDaysDisplay {
    if (isEveryday) return 'Everyday';
    if (repeatDays.isEmpty) return 'Never';

    final dayNames = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    final selectedDays =
        repeatDays.toList()..sort();
    return selectedDays.map((d) => dayNames[d]).join(', ');
  }

  PrayerAlarmSettings copyWith({
    PrayerType? prayerType,
    bool? isEnabled,
    Set<int>? repeatDays,
    NotificationSound? notificationSound,
    PreAdhanReminder? preAdhanReminder,
  }) {
    return PrayerAlarmSettings(
      prayerType: prayerType ?? this.prayerType,
      isEnabled: isEnabled ?? this.isEnabled,
      repeatDays: repeatDays ?? this.repeatDays,
      notificationSound: notificationSound ?? this.notificationSound,
      preAdhanReminder: preAdhanReminder ?? this.preAdhanReminder,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'prayerType': prayerType.name,
      'isEnabled': isEnabled,
      'repeatDays': repeatDays.toList(),
      'notificationSound': notificationSound.soundKey,
      'preAdhanReminder': preAdhanReminder.minutes,
    };
  }

  factory PrayerAlarmSettings.fromJson(Map<String, dynamic> json) {
    return PrayerAlarmSettings(
      prayerType: PrayerType.values.firstWhere(
        (e) => e.name == json['prayerType'],
        orElse: () => PrayerType.fajr,
      ),
      isEnabled: json['isEnabled'] as bool? ?? false,
      repeatDays: (json['repeatDays'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toSet() ??
          {0, 1, 2, 3, 4, 5, 6},
      notificationSound: NotificationSound.fromSoundKey(
        json['notificationSound'] as String? ?? 'adhan_madina',
      ),
      preAdhanReminder: PreAdhanReminder.fromMinutes(
        json['preAdhanReminder'] as int? ?? 0,
      ),
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory PrayerAlarmSettings.fromJsonString(String jsonString) {
    return PrayerAlarmSettings.fromJson(
      jsonDecode(jsonString) as Map<String, dynamic>,
    );
  }

  @override
  List<Object?> get props => [
        prayerType,
        isEnabled,
        repeatDays,
        notificationSound,
        preAdhanReminder,
      ];
}
