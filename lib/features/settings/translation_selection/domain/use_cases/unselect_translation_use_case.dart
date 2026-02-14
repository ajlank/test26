import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class UnselectTranslationUseCase {
  final TranslationRepository repository;

  UnselectTranslationUseCase(this.repository);

  Future<void> execute(String fileName) async {
    return await repository.unselectTranslation(fileName);
  }
}
