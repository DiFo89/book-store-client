abstract class CartEvent {}

class CartEventFetch extends CartEvent {}

class CartEventAddItem extends CartEvent {
  final int bookId;
  final int quantity;

  new({required this.bookId, required this.quantity});
}
