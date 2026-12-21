import 'package:book_store_client/core/config/constants/project_locales.dart';
import 'package:book_store_client/features/language/domain/repository/local_language_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/assign_language_command.dart';
import '../model/language_model.dart';

class LanguageUseCase {
  final LocalLanguageRepository _localLanguageRepository;

  new(this._localLanguageRepository);

  Future<Result<LanguageModel>> getCurrentLanguage() async {
    final response = await _localLanguageRepository.getCurrentLanguage();
    return response.map((el) {
      if (el == null) {
        final LanguageModel defaultlanguage = ProjectLocales.defaultLanguage;
        setCurrentLanguage(
          AssignLanguageCommand(languageModel: defaultlanguage),
        );
        return defaultlanguage;
      } else {
        return el;
      }
    });
  }

  Future<Result> setCurrentLanguage(AssignLanguageCommand command) async {
    return _localLanguageRepository.setCurrentLanguage(command);
  }
}
