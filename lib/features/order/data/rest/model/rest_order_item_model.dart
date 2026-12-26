import 'package:book_store_client/features/book/data/rest/model/rest_book_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rest_order_item_model.g.dart';

@JsonSerializable()
class RestOrderItemModel {
  final int id;
  final RestBookModel book;
  final String bookTitle;
  final double price;
  final int quantity;

  new({
    required this.id,
    required this.book,
    required this.bookTitle,
    required this.price,
    required this.quantity,
  });

  factory RestOrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$RestOrderItemModelFromJson(json);

  static List<RestOrderItemModel> fromJsonList(List list) {
    return list.map((el) => RestOrderItemModel.fromJson(el)).toList();
  }
}
