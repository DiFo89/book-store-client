import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/language/domain/command/assign_language_command.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';

abstract class LocalLanguageRepository {
  Future<Result<LanguageModel?>> getCurrentLanguage();
  Future<Result> setCurrentLanguage(AssignLanguageCommand command);
}
