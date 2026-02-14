import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/qiblah/domain/repositories/qiblah_repository.dart';

class GetQiblahDirectionUseCase {
  final QiblahRepository _repository;

  GetQiblahDirectionUseCase({required QiblahRepository repository})
    : _repository = repository;

  QiblahDirection call({
    required double latitude,
    required double longitude,
    required double currentHeading,
    double? accuracy,
  }) {
    return _repository.calculateQiblahDirection(
      latitude: latitude,
      longitude: longitude,
      currentHeading: currentHeading,
      accuracy: accuracy,
    );
  }
}
