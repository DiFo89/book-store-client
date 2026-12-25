import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:book_store_client/features/book/data/rest/model/rest_book_model.dart';
import 'package:dio/dio.dart';

class RestBookService {
  final Dio _dio;

  new(this._dio);

  Future<Result<List<RestBookModel>>> getBooks() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.get(UrlStore.books);

      return Result.success(RestBookModel.fromJsonList(response.data));
    });
  }
}
