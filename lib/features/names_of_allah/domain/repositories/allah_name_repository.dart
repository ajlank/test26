import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';

abstract class AllahNameRepository {
  Future<List<AllahNameEntity>> getAllNames({required String languageCode});
  Future<AllahNameEntity?> getNameById(int id, {required String languageCode});
}
