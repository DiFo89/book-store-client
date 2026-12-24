abstract class BookReviewsEvent {}

class BookReviewsEventFetch extends BookReviewsEvent {
  final int bookId;

  new({required this.bookId});
}
