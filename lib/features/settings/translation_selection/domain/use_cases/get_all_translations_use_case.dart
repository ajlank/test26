import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class GetAllTranslationsUseCase {
  final TranslationRepository repository;

  GetAllTranslationsUseCase(this.repository);

  Future<List<TranslationFileEntity>> execute() async {
    return await repository.getAllTranslations();
  }
}
