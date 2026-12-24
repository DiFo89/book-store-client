class UpdateReviewCommand {
  final int id;
  final String title;
  final String comment;
  final int bookId;
  final int rating;

  new({
    required this.id,
    required this.title,
    required this.comment,
    required this.bookId,
    required this.rating,
  });
}
