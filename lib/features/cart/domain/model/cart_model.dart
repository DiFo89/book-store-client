import 'package:book_store_client/features/cart/domain/model/cart_item_model.dart';

class CartModel {
  final int id;
  final int userId;
  final int totalItems;
  final double totalAmount;
  final List<CartItemModel> items;

  new({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.totalItems,
  });
}
