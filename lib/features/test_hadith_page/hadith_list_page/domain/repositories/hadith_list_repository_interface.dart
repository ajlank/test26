import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';

abstract class IHadithListRepository {
  List<HadithDetailEntity> getHadiths();
}
