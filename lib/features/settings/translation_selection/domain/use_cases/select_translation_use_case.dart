import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class SelectTranslationUseCase {
  final TranslationRepository repository;

  SelectTranslationUseCase(this.repository);

  Future<void> execute(String fileName) async {
    return await repository.selectTranslation(fileName);
  }
}
