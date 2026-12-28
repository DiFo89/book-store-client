import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/di/auth_dio_interceptor.dart';
import 'package:book_store_client/features/authorization/di/authorization_di.dart';
import 'package:book_store_client/features/book/di/book_di.dart';
import 'package:book_store_client/features/cart/di/cart_di.dart';
import 'package:book_store_client/features/credentials/di/credentials_di.dart';
import 'package:book_store_client/features/language/di/language_di.dart';
import 'package:book_store_client/features/order/di/order_di.dart';
import 'package:book_store_client/features/profile/di/profile_di.dart';
import 'package:book_store_client/features/review/di/review_di.dart';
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
    _getIt.registerSingleton(
      Dio(
        BaseOptions(
          baseUrl: UrlStore.baseUrl,
          headers: {'content-type': 'application/json'},
        ),
      ),
    );

    registerAuthorization(_getIt);

    _getIt<Dio>().interceptors.add(AuthDioInterceptor(_getIt()));

    registerLanguage(_getIt);
    registerProfile(_getIt);
    registerBook(_getIt);
    registerCart(_getIt);
    registerCredentials(_getIt);
    registerOrder(_getIt);
    registerReview(_getIt);
  }
}
