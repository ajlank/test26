import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_last_read_repository.dart';

/// Use case for saving the last read hadith
class SaveLastReadUseCase {
  final HadithLastReadRepository _repository;

  SaveLastReadUseCase(this._repository);

  /// Execute the use case to save the last read hadith
  ///
  /// [lastRead] - The hadith last read entity to save
  Future<void> call(HadithLastReadEntity lastRead) {
    return _repository.saveLastRead(lastRead);
  }
}
