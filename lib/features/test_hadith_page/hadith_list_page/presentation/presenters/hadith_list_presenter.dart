import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_list_page/domain/repositories/hadith_list_repository_interface.dart';

class HadithListPresenter {
  final IHadithListRepository repository;

  HadithListPresenter({required this.repository});

  List<HadithDetailEntity> getHadiths() {
    return repository.getHadiths();
  }
}
