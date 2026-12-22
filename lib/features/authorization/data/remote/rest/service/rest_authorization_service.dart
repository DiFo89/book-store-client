import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/model/rest_authorization_model.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/request/rest_authorization_login_request.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/request/rest_authorization_registration_request.dart';
import 'package:dio/dio.dart';

class RestAuthorizationService {
  final Dio _dio;

  RestAuthorizationService(this._dio);

  Future<Result<RestAuthorizationModel>> login(
    RestAuthorizationLoginRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(UrlStore.login, data: request.toBody);
      return Result.success(RestAuthorizationModel.fromJson(response.data));
    });
  }

  Future<Result> logout() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      await _dio.post(UrlStore.logout);
      return Result.success(null);
    });
  }

  Future<Result<RestAuthorizationModel>> registration(
    RestAuthorizationRegistrationRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(
        UrlStore.registration,
        data: request.toBody,
      );
      return Result.success(RestAuthorizationModel.fromJson(response.data));
    });
  }
}
