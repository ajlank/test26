import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';

class GetSelectedTranslationsUseCase {
  final TranslationRepository repository;

  GetSelectedTranslationsUseCase(this.repository);

  Future<List<String>> execute() async {
    return await repository.getSelectedTranslations();
  }
}
