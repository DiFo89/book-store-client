import 'package:book_store_client/features/order/data/rest/model/rest_order_item_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rest_order_model.g.dart';

@JsonSerializable()
class RestOrderModel {
  final int id;
  final int userId;
  final String status;
  final double totalAmount;
  final List<RestOrderItemModel> items;
  final String createdAt;
  final String? updatedAt;

  new({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RestOrderModel.fromJson(Map<String, dynamic> json) =>
      _$RestOrderModelFromJson(json);

  static List<RestOrderModel> fromJsonList(List list) {
    return list.map((el) => RestOrderModel.fromJson(el)).toList();
  }
}
