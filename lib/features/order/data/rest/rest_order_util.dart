import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/order/data/rest/mapper/rest_order_mapper.dart';
import 'package:book_store_client/features/order/data/rest/service/rest_order_service.dart';
import 'package:book_store_client/features/order/domain/model/order_model.dart';

class RestOrderUtil {
  final RestOrderService _service;
  final RestOrderMapper _mapper;

  new(this._service, this._mapper);

  Future<Result<List<OrderModel>>> getOrders() async {
    final response = await _service.getOrders();

    return response.map((el) => _mapper.fromRestponseList(el));
  }

  Future<Result<OrderModel>> createOrder() async {
    final response = await _service.createOrder();

    return response.map((el) => _mapper.fromResponse(el));
  }
}
