import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_last_read_repository.dart';

/// Use case for getting the last read hadith
class GetLastReadUseCase {
  final HadithLastReadRepository _repository;

  GetLastReadUseCase(this._repository);

  /// Execute the use case to get the last read hadith
  ///
  /// Returns the last read hadith entity, or null if no hadith has been read
  HadithLastReadEntity? call() {
    return _repository.getLastRead();
  }
}
