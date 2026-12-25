import 'package:book_store_client/features/book/domain/model/book_model.dart';

class CartItemModel {
  final int id;
  final BookModel book;
  final int quantity;
  final int cartId;

  new({
    required this.id,
    required this.book,
    required this.quantity,
    required this.cartId,
  });
}
