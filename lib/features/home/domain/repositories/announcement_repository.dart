import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';

abstract class AnnouncementRepository {
  /// Listen to announcement updates from Firebase
  void getAnnouncement({
    required void Function(HomeAnnouncementEntity?) onAnnouncement,
  });

  /// Close/dismiss the announcement
  Future<void> closeAnnouncement({required bool userSeen});

  /// Fetch announcement once (non-streaming)
  Future<HomeAnnouncementEntity?> fetchAnnouncement();
}
