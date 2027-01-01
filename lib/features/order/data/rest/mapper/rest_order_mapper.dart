import 'package:book_store_client/features/order/data/rest/mapper/rest_order_item_mapper.dart';
import 'package:book_store_client/features/order/data/rest/model/rest_order_model.dart';
import 'package:book_store_client/features/order/domain/model/order_model.dart';
import 'package:book_store_client/features/order/domain/model/order_status.dart';

class RestOrderMapper {
  final RestOrderItemMapper _itemMapper;

  new(this._itemMapper);

  OrderModel fromResponse(RestOrderModel model) {
    return OrderModel(
      id: model.id,
      userId: model.userId,
      status: toOrderStatus(model.status),
      totalAmount: model.totalAmount,
      items: _itemMapper.fromResponseList(model.items),
      createdAt: DateTime.parse(model.createdAt),
      updatedAt: model.updatedAt == null
          ? null
          : DateTime.parse(model.updatedAt!),
    );
  }

  OrderStatus toOrderStatus(String status) {
    return switch (status) {
      'NEW' => OrderStatus.newer,
      'PAID' => OrderStatus.paid,
      'SHIPPED' => OrderStatus.shipped,
      'DELIVERED' => OrderStatus.delievered,
      _ => OrderStatus.canceled,
    };
  }

  List<OrderModel> fromRestponseList(List<RestOrderModel> list) {
    return list.map((el) => fromResponse(el)).toList();
  }
}
