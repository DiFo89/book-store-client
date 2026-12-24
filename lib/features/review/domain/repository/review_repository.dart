import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/review/domain/command/book_reviews_command.dart';
import 'package:book_store_client/features/review/domain/command/create_review_command.dart';
import 'package:book_store_client/features/review/domain/command/delete_review_command.dart';
import 'package:book_store_client/features/review/domain/command/update_review_command.dart';
import 'package:book_store_client/features/review/domain/model/review_model.dart';

abstract class ReviewRepository {
  Future<Result<ReviewModel>> createReview(CreateReviewCommand command);
  Future<Result<ReviewModel>> updateReview(UpdateReviewCommand command);
  Future<Result> deleteReview(DeleteReviewCommand command);
  Future<Result<List<ReviewModel>>> getUserReviews();
  Future<Result<List<ReviewModel>>> getBookReviews(BookReviewsCommand command);
  Future<Result<ReviewModel?>> getUserReviewAtBook(BookReviewsCommand command);
}
