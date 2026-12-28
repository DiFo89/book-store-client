import 'package:book_store_client/features/credentials/data/repository/shared_prefs_credentials_repository.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/mapper/shared_prefs_credentials_mapper.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/service/shared_prefs_credentials_service.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/shared_prefs_credentials_util.dart';
import 'package:book_store_client/features/credentials/domain/repository/credentials_repository.dart';
import 'package:book_store_client/features/credentials/domain/use_case/credentials_use_case.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_bloc.dart';
import 'package:get_it/get_it.dart';

void registerCredentials(GetIt getIt) {
  getIt.registerSingleton(SharedPrefsCredentialsService(getIt()));
  getIt.registerSingleton(SharedPrefsCredentialsMapper());
  getIt.registerSingleton(SharedPrefsCredentialsUtil(getIt(), getIt()));
  getIt.registerSingleton<CredentialsRepository>(
    SharedPrefsCredentialsRepository(getIt()),
  );
  getIt.registerSingleton(CredentialsUseCase(repository: getIt()));
  getIt.registerFactory(() => CredentialsBloc(getIt()));
}
