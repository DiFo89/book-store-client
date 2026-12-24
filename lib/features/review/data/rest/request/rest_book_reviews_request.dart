class RestBookReviewsRequest {
  final int bookId;

  new({required this.bookId});

  Map<String, String> get toQueryParams => {'bookId': bookId.toString()};
}
