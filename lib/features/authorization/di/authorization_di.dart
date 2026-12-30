import 'package:book_store_client/features/authorization/data/local/repository/shared_prefs_local_authorization_repository.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/mapper/shared_prefs_local_authorization_mapper.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/service/shared_prefs_local_authorization_service.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/shared_prefs_local_authorization_util.dart';
import 'package:book_store_client/features/authorization/data/remote/repository/rest_authorization_repository.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/mapper/rest_authorization_mapper.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/service/rest_authorization_service.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/rest_authorization_util.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:book_store_client/features/authorization/domain/repository/authorization_repository.dart';
import 'package:book_store_client/features/authorization/domain/repository/local_authorization_repository.dart';
import 'package:book_store_client/features/authorization/domain/use_case/authorization_use_case.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../core/config/constants/url_store.dart';
import '../presentation/bloc/authorization_bloc.dart';

void registerAuthorization(GetIt getIt, AuthorizationModel? initAuthorization) {
  getIt.registerSingleton(AuthorizationBloc(getIt(), initAuthorization));
}

void registerPreBootAuthorization(GetIt getIt) {
  final dio = Dio(
    BaseOptions(
      baseUrl: UrlStore.baseUrl,
      headers: {'content-type': 'application/json'},
    ),
  );
  getIt.registerSingleton(RestAuthorizationService(dio));
  getIt.registerSingleton(RestAuthorizationMapper());
  getIt.registerSingleton(RestAuthorizationUtil(getIt(), getIt()));
  getIt.registerSingleton<AuthorizationRepository>(
    RestAuthorizationRepository(getIt()),
  );

  getIt.registerSingleton(SharedPrefsLocalAuthorizationService(getIt()));
  getIt.registerSingleton(SharedPrefsLocalAuthorizationMapper());
  getIt.registerSingleton(SharedPrefsLocalAuthorizationUtil(getIt(), getIt()));
  getIt.registerSingleton<LocalAuthorizationRepository>(
    SharedPrefsLocalAuthorizationRepository(getIt()),
  );

  getIt.registerSingleton(AuthorizationUseCase(getIt(), getIt()));
}
