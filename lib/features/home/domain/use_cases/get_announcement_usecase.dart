import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';
import 'package:one_ummah/features/home/domain/repositories/announcement_repository.dart';

class GetAnnouncementUseCase {
  GetAnnouncementUseCase(this._repository);

  final AnnouncementRepository _repository;

  /// Listen to announcement updates
  void call({required void Function(HomeAnnouncementEntity?) onAnnouncement}) {
    _repository.getAnnouncement(onAnnouncement: onAnnouncement);
  }

  /// Fetch announcement once
  Future<HomeAnnouncementEntity?> fetch() async {
    return _repository.fetchAnnouncement();
  }
}
