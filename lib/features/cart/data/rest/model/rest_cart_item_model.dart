import 'package:book_store_client/features/book/data/rest/model/rest_book_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rest_cart_item_model.g.dart';

@JsonSerializable()
class RestCartItemModel {
  final int id;
  final RestBookModel book;
  final int quantity;
  final int cartId;

  new({
    required this.id,
    required this.book,
    required this.quantity,
    required this.cartId,
  });

  factory RestCartItemModel.fromJson(Map<String, dynamic> json) =>
      _$RestCartItemModelFromJson(json);

  static List<RestCartItemModel> fromJsonList(List list) {
    return list.map((el) => RestCartItemModel.fromJson(el)).toList();
  }
}
