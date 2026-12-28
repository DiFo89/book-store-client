import 'package:book_store_client/core/common/rest_error_model.dart';
import 'package:dio/dio.dart';

import '../common/response_model.dart';

class DioUtils {
  static Future<Result<T>> catchErrorsAtRequest<T>(
    Future<Result<T>> Function() requestLogic, [
    Future<String?> Function(DioException dioError)? onDioError,
  ]) async {
    try {
      return await requestLogic();
    } on DioException catch (dioError) {
      String errorMessage = 'Error on load data';
      final responseStatus = dioError.response?.statusCode;
      final statusCode = responseStatus == 0 ? 1 : responseStatus ?? 1;

      if (dioError.type == DioExceptionType.connectionTimeout ||
          DioExceptionType.sendTimeout == dioError.type ||
          dioError.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Timeout error';
      } else if (dioError.type == DioExceptionType.connectionError) {
        errorMessage = 'Connection error';
      } else if (dioError.type == DioExceptionType.badResponse) {
        try {
          RestErrorModel error = RestErrorModel.fromJson(
            dioError.response?.data,
          );
          errorMessage = error.message ?? 'Error on server: ${error.code}';
        } catch (e) {
          errorMessage = 'Error on server: $statusCode';
        }
      }
      if (onDioError != null) {
        final String? errorResponse = await onDioError(dioError);
        if (errorResponse != null) {
          errorMessage = errorResponse;
        }
      }
      return Result.failure(
        ErrorData(statusCode: statusCode, message: errorMessage),
      );
    } catch (error) {
      return Result.failure(
        ErrorData(
          statusCode: ErrorData.localStatusCode,
          message: 'Unknown Error - $error',
        ),
      );
    }
  }
}
