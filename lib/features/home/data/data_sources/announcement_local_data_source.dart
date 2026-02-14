import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';

class AnnouncementLocalDataSource {
  AnnouncementLocalDataSource(this._localCacheService);

  final LocalCacheService _localCacheService;

  static const String _lastShownAnnouncementIdKey =
      'last_shown_announcement_id_key';

  /// Save the ID of the shown announcement
  Future<void> saveShownAnnouncementId(int announcementId) async {
    await _localCacheService.saveData(
      key: _lastShownAnnouncementIdKey,
      value: announcementId,
    );
  }

  /// Get the ID of the last shown announcement
  int? getLastShownAnnouncementId() {
    return _localCacheService.getData<int>(key: _lastShownAnnouncementIdKey);
  }

  /// Check if the announcement should be published
  /// Returns true if:
  /// - The announcement ID is valid (>= 0)
  /// - The announcement is set to publish
  /// - The announcement hasn't been shown before (different ID)
  bool shouldPublishAnnouncement(HomeAnnouncementEntity announcement) {
    if (announcement.id < 0) return false;
    if (!announcement.publish) return false;

    final int? lastShownId = getLastShownAnnouncementId();
    if (lastShownId == null) return true;

    return lastShownId != announcement.id;
  }
}
