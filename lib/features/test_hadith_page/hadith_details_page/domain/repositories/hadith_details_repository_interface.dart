import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';

abstract class IHadithDetailsRepository {
  List<HadithEntity> getHadiths();
}
