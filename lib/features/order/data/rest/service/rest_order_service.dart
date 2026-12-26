import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:book_store_client/features/order/data/rest/model/rest_order_model.dart';
import 'package:dio/dio.dart';

class RestOrderService {
  final Dio _dio;

  new(this._dio);

  Future<Result<List<RestOrderModel>>> getOrders() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.get(UrlStore.order);
      return Result.success(RestOrderModel.fromJsonList(response.data));
    });
  }

  Future<Result<RestOrderModel>> createOrder() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(UrlStore.order);
      return Result.success(RestOrderModel.fromJson(response.data));
    });
  }
}
