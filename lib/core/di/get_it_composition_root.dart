import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/di/auth_dio_interceptor.dart';
import 'package:book_store_client/features/authorization/di/authorization_di.dart';
import 'package:book_store_client/features/language/di/language_di.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetItCompositionRoot {
  final GetIt _getIt;
  GetItCompositionRoot() : _getIt = GetIt.instance;
  Future<void> composeDependencies() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    _getIt.registerSingleton<SharedPreferences>(
      sharedPreferences,
      signalsReady: true,
    );
    _getIt.registerSingleton(Dio(BaseOptions(baseUrl: UrlStore.baseUrl)));

    registerAuthorization(_getIt);

    _getIt<Dio>().interceptors.add(AuthDioInterceptor(_getIt()));

    registerLanguage(_getIt);
  }
}
