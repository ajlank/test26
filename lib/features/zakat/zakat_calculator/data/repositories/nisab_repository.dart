import 'package:one_ummah/features/zakat/zakat_calculator/data/datasources/nisab_data_source.dart';

abstract class NisabRepository {
  Future<NisabData> getNisabData();
}

class NisabRepositoryImpl implements NisabRepository {
  final NisabDataSource _dataSource;

  NisabRepositoryImpl(this._dataSource);

  @override
  Future<NisabData> getNisabData() async {
    return _dataSource.fetchNisabData();
  }
}
