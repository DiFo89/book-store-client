import 'package:book_store_client/features/language/data/local/shared_prefs/model/shared_prefs_language_model.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/request/shared_prefs_assign_language_request.dart';
import 'package:book_store_client/features/language/domain/command/assign_language_command.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:flutter/painting.dart';

class SharedPrefsLanguageMapper {
  SharedPrefsLanguageModel toSharedPrefsModel(LanguageModel model) {
    return SharedPrefsLanguageModel(
      name: model.name,
      languageCode: model.locale.languageCode,
      countryCode: model.locale.countryCode,
    );
  }

  LanguageModel? fromSharedPrefsModel(SharedPrefsLanguageModel? model) {
    if (model == null) {
      return null;
    }
    return LanguageModel(
      name: model.name,
      locale: Locale(model.languageCode, model.countryCode),
    );
  }

  SharedPrefsAssignLanguageRequest toSharedPrefsAssingRequest(
    AssignLanguageCommand command,
  ) {
    return SharedPrefsAssignLanguageRequest(
      languageModel: toSharedPrefsModel(command.languageModel),
    );
  }
}
