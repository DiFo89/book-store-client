import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/order/domain/model/order_model.dart';

abstract class OrderRepository {
  Future<Result<List<OrderModel>>> getOrders();
  Future<Result<OrderModel>> createOrder();
}
