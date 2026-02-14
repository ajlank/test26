import 'package:one_ummah/features/names_of_allah/data/datasources/allah_name_datasource.dart';
import 'package:one_ummah/features/names_of_allah/domain/entities/allah_name_entity.dart';
import 'package:one_ummah/features/names_of_allah/domain/repositories/allah_name_repository.dart';

class AllahNameRepositoryImpl implements AllahNameRepository {
  final AllahNameDataSource _dataSource;

  AllahNameRepositoryImpl(this._dataSource);

  @override
  Future<List<AllahNameEntity>> getAllNames({required String languageCode}) {
    return _dataSource.getAllNames(languageCode: languageCode);
  }

  @override
  Future<AllahNameEntity?> getNameById(int id, {required String languageCode}) {
    return _dataSource.getNameById(id, languageCode: languageCode);
  }
}
