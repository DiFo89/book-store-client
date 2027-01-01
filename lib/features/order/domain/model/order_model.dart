import 'package:book_store_client/features/order/domain/model/order_item_model.dart';
import 'package:book_store_client/features/order/domain/model/order_status.dart';

class OrderModel {
  final int id;
  final int userId;
  final OrderStatus status;
  final double totalAmount;
  final List<OrderItemModel> items;
  final DateTime createdAt;
  final DateTime? updatedAt;

  new({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });
}
