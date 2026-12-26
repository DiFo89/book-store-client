import 'package:book_store_client/features/book/domain/model/book_model.dart';

class OrderItemModel {
  final int id;
  final BookModel book;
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
}
