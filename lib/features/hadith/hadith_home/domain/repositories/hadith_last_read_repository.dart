import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_last_read_entity.dart';

/// Abstract repository interface for Hadith last read data
abstract class HadithLastReadRepository {
  /// Save the last read hadith
  Future<void> saveLastRead(HadithLastReadEntity lastRead);

  /// Get the last read hadith
  HadithLastReadEntity? getLastRead();

  /// Clear the last read hadith
  Future<void> clearLastRead();
}
