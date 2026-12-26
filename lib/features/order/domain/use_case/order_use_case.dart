import 'package:book_store_client/features/order/domain/repository/order_repository.dart';

import '../../../../core/common/response_model.dart';
import '../model/order_model.dart';

class OrderUseCase {
  final OrderRepository _repository;

  new(this._repository);

  Future<Result<List<OrderModel>>> getOrders() async {
    return _repository.getOrders();
  }

  Future<Result<OrderModel>> createOrder() async {
    return _repository.createOrder();
  }
}
