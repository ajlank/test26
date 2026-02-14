import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/test_dua_page/test_dua_details_page/data/repositories/test_dua_details_repository.dart';

class TestDuaDetailsPresenter {
  List<DuaEntity> getSampleDuas() {
    return TestDuaDetailsRepository.getSampleDuas();
  }
}
