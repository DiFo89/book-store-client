class CreateCartItemCommand {
  final int bookId;
  final int quantity;

  new({required this.bookId, required this.quantity});
}
