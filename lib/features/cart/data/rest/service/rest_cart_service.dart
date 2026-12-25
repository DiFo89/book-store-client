import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:book_store_client/features/cart/data/rest/model/rest_cart_model.dart';
import 'package:book_store_client/features/cart/data/rest/request/rest_create_cart_item_request.dart';
import 'package:dio/dio.dart';

class RestCartService {
  final Dio _dio;

  new(this._dio);

  Future<Result<RestCartModel>> getCart() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.get(UrlStore.cart);
      return Result.success(RestCartModel.fromJson(response.data));
    });
  }

  Future<Result<RestCartModel>> addCartItem(
    RestCreateCartItemRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(UrlStore.cart, data: request.toBody);
      return Result.success(RestCartModel.fromJson(response.data));
    });
  }
}
