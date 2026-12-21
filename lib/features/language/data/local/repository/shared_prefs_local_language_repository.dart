import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/shared_prefs_language_util.dart';
import 'package:book_store_client/features/language/domain/command/assign_language_command.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:book_store_client/features/language/domain/repository/local_language_repository.dart';

class SharedPrefsLocalLanguageRepository extends LocalLanguageRepository {
  final SharedPrefsLanguageUtil _util;

  new(this._util);
  @override
  Future<Result<LanguageModel?>> getCurrentLanguage() async {
    return _util.getCurrentLanguage();
  }

  @override
  Future<Result> setCurrentLanguage(AssignLanguageCommand command) async {
    return _util.setCurrentLanguage(command);
  }
}
