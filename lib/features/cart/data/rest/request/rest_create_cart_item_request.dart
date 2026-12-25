class RestCreateCartItemRequest {
  final int bookId;
  final int quantity;

  new({required this.bookId, required this.quantity});

  Map<String, dynamic> get toBody => {'bookId': bookId, 'quantity': quantity};
}
