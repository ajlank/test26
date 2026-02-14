import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:one_ummah/features/home/data/mappers/announcement_mapper.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';

class AnnouncementRemoteDataSource {
  AnnouncementRemoteDataSource({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  /// Listen to remote notice from Firebase
  /// Collection: remote-notice, Document: notice-bn
  void getRemoteNotice({
    required void Function(HomeAnnouncementEntity) onNotice,
  }) {
    _firestore
        .collection('remote-notice')
        .doc('notice-bn')
        .snapshots()
        .listen(
          (docSnapshot) {
            final Map<String, dynamic> data = docSnapshot.data() ?? {};
            final HomeAnnouncementEntity announcement = mapDtoToAnnouncement(
              data,
            );
            onNotice(announcement);
          },
          onError: (error) {
            onNotice(HomeAnnouncementEntity.empty());
          },
        );
  }

  /// Fetch remote notice once (non-streaming)
  Future<HomeAnnouncementEntity> fetchRemoteNotice() async {
    try {
      final docSnapshot = await _firestore
          .collection('remote-notice')
          .doc('notice-bn')
          .get();
      final Map<String, dynamic> data = docSnapshot.data() ?? {};
      if (data.isNotEmpty) {
        return mapDtoToAnnouncement(data);
      }
      return HomeAnnouncementEntity.empty();
    } catch (e) {
      return HomeAnnouncementEntity.empty();
    }
  }
}
