import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';

abstract class QiblahRepository {
  QiblahDirection calculateQiblahDirection({
    required double latitude,
    required double longitude,
    required double currentHeading,
    double? accuracy,
  });

  double calculateBearingToKaaba({
    required double latitude,
    required double longitude,
  });

  double calculateDistanceToKaaba({
    required double latitude,
    required double longitude,
  });
}
