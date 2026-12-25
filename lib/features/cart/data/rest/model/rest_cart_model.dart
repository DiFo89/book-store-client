import 'package:book_store_client/features/cart/data/rest/model/rest_cart_item_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rest_cart_model.g.dart';

@JsonSerializable()
class RestCartModel {
  final int id;
  final int userId;
  final int totalItems;
  final double totalAmount;
  final List<RestCartItemModel> items;

  new({
    required this.id,
    required this.userId,
    required this.totalItems,
    required this.totalAmount,
    required this.items,
  });

  factory RestCartModel.fromJson(Map<String, dynamic> json) =>
      _$RestCartModelFromJson(json);
}
