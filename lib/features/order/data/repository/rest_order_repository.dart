import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/order/data/rest/rest_order_util.dart';
import 'package:book_store_client/features/order/domain/model/order_model.dart';
import 'package:book_store_client/features/order/domain/repository/order_repository.dart';

class RestOrderRepository implements OrderRepository {
  final RestOrderUtil _util;

  new(this._util);

  @override
  Future<Result<OrderModel>> createOrder() async {
    return _util.createOrder();
  }

  @override
  Future<Result<List<OrderModel>>> getOrders() async {
    return _util.getOrders();
  }
}
