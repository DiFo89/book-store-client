import 'dart:developer';

import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_state.dart';
import 'package:dio/dio.dart';

class AuthDioInterceptor extends Interceptor {
  final AuthorizationBloc _authorizationBloc;

  AuthDioInterceptor(this._authorizationBloc);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_authorizationBloc.state is AuthorizationStateLogin) {
      options.headers['Authorization'] =
          'Bearer ${(_authorizationBloc.state as AuthorizationStateLogin).authorization.token}';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    log(
      "Dio error [${err.requestOptions.path}]: ${err.message ?? err.error.toString()}",
    );
    if (err.response?.statusCode == 401 &&
        _authorizationBloc.state is AuthorizationStateLogin) {
      _authorizationBloc.add(AuthorizationEventLogout());
    }
    super.onError(err, handler);
  }
}
