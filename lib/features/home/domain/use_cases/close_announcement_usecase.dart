import 'package:one_ummah/features/home/domain/repositories/announcement_repository.dart';

class CloseAnnouncementUseCase {
  CloseAnnouncementUseCase(this._repository);

  final AnnouncementRepository _repository;

  Future<void> call({required bool userSeen}) async {
    await _repository.closeAnnouncement(userSeen: userSeen);
  }
}
