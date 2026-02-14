import 'package:one_ummah/features/qiblah/data/datasources/qiblah_local_datasource.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/qiblah/domain/repositories/qiblah_repository.dart';

class QiblahRepositoryImpl implements QiblahRepository {
  final QiblahLocalDataSource _localDataSource;

  QiblahRepositoryImpl({required QiblahLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  @override
  QiblahDirection calculateQiblahDirection({
    required double latitude,
    required double longitude,
    required double currentHeading,
    double? accuracy,
  }) {
    final bearing = calculateBearingToKaaba(
      latitude: latitude,
      longitude: longitude,
    );
    final distance = calculateDistanceToKaaba(
      latitude: latitude,
      longitude: longitude,
    );

    return QiblahDirection(
      bearingToKaaba: bearing,
      distanceToKaaba: distance,
      currentHeading: currentHeading,
      accuracy: accuracy,
      calculatedAt: DateTime.now(),
    );
  }

  @override
  double calculateBearingToKaaba({
    required double latitude,
    required double longitude,
  }) {
    return _localDataSource.calculateBearing(
      latitude: latitude,
      longitude: longitude,
    );
  }

  @override
  double calculateDistanceToKaaba({
    required double latitude,
    required double longitude,
  }) {
    return _localDataSource.calculateDistance(
      latitude: latitude,
      longitude: longitude,
    );
  }
}
