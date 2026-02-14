import 'package:one_ummah/features/home/data/data_sources/announcement_local_data_source.dart';
import 'package:one_ummah/features/home/data/data_sources/announcement_remote_data_source.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';
import 'package:one_ummah/features/home/domain/repositories/announcement_repository.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  AnnouncementRepositoryImpl(this._remoteDataSource, this._localDataSource);

  final AnnouncementRemoteDataSource _remoteDataSource;
  final AnnouncementLocalDataSource _localDataSource;

  HomeAnnouncementEntity? _currentAnnouncement;

  @override
  void getAnnouncement({
    required void Function(HomeAnnouncementEntity?) onAnnouncement,
  }) {
    _remoteDataSource.getRemoteNotice(
      onNotice: (announcement) {
        final bool shouldPublish = _localDataSource.shouldPublishAnnouncement(
          announcement,
        );

        if (!shouldPublish) {
          onAnnouncement(null);
          return;
        }

        _currentAnnouncement = announcement;
        onAnnouncement(announcement);
      },
    );
  }

  @override
  Future<void> closeAnnouncement({required bool userSeen}) async {
    final int? announcementId = _currentAnnouncement?.id;
    if (announcementId == null || announcementId < 0) return;

    await _localDataSource.saveShownAnnouncementId(announcementId);
    _currentAnnouncement = null;
  }

  @override
  Future<HomeAnnouncementEntity?> fetchAnnouncement() async {
    final announcement = await _remoteDataSource.fetchRemoteNotice();
    if (announcement.isEmpty) return null;

    final bool shouldPublish = _localDataSource.shouldPublishAnnouncement(
      announcement,
    );
    if (!shouldPublish) return null;

    _currentAnnouncement = announcement;
    return announcement;
  }
}
