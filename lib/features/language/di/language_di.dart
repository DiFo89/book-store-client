import 'package:book_store_client/features/language/data/local/repository/shared_prefs_local_language_repository.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/mapper/shared_prefs_language_mapper.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/service/shared_prefs_language_service.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/shared_prefs_language_util.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:book_store_client/features/language/domain/repository/local_language_repository.dart';
import 'package:book_store_client/features/language/domain/use_case/language_use_case.dart';
import 'package:get_it/get_it.dart';

import '../presentation/bloc/language_bloc.dart';

void registerLanguage(GetIt getIt) {
  getIt.registerSingleton(SharedPrefsLanguageService(getIt()));
  getIt.registerSingleton(SharedPrefsLanguageMapper());
  getIt.registerSingleton(SharedPrefsLanguageUtil(getIt(), getIt()));
  getIt.registerSingleton<LocalLanguageRepository>(
    SharedPrefsLocalLanguageRepository(getIt()),
  );
  getIt.registerSingleton(LanguageUseCase(getIt()));
  getIt.registerFactoryParam(
    (p1, p2) => LanguageBloc(getIt(), p1 as LanguageModel?),
  );
}
