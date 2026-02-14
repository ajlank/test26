import 'package:equatable/equatable.dart';

/// Entity representing app update information from Firebase
class UpdateInfoEntity extends Equatable {
  const UpdateInfoEntity({
    required this.changeLog,
    required this.latestVersion,
    required this.forceUpdate,
    required this.askToUpdate,
    required this.title,
  });

  factory UpdateInfoEntity.empty() {
    return const UpdateInfoEntity(
      changeLog: '',
      latestVersion: '',
      forceUpdate: false,
      title: '',
      askToUpdate: false,
    );
  }

  /// Factory to create entity from Firebase JSON
  factory UpdateInfoEntity.fromJson(Map<String, dynamic> json) {
    return UpdateInfoEntity(
      changeLog:
          json['change_log'] as String? ??
          'One Ummah has some new features and bug fixes.',
      latestVersion: json['version'] as String? ?? '1.0.0',
      forceUpdate: json['force_update'] as bool? ?? false,
      title: json['title'] as String? ?? 'Update Available',
      askToUpdate: false,
    );
  }

  final String changeLog;
  final String latestVersion;
  final bool forceUpdate;
  final String title;
  final bool askToUpdate;

  /// Creates a new entity with askToUpdate computed based on version comparison
  UpdateInfoEntity updateAskToUpdate({required String currentVersion}) {
    return UpdateInfoEntity(
      changeLog: changeLog,
      latestVersion: latestVersion,
      forceUpdate: forceUpdate,
      title: title,
      askToUpdate: currentVersion != latestVersion && forceUpdate,
    );
  }

  @override
  List<Object?> get props => [
    changeLog,
    latestVersion,
    forceUpdate,
    title,
    askToUpdate,
  ];
}
