class CreateReviewCommand {
  final String title;
  final String comment;
  final int bookId;
  final int rating;

  new({
    required this.title,
    required this.comment,
    required this.bookId,
    required this.rating,
  });
}
