import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_details_page/domain/repositories/hadith_details_repository_interface.dart';

class HadithDetailsPresenter {
  final IHadithDetailsRepository repository;

  HadithDetailsPresenter({required this.repository});

  List<HadithEntity> getHadiths() {
    return repository.getHadiths();
  }
}
