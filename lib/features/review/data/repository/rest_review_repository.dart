import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/review/data/rest/rest_review_util.dart';
import 'package:book_store_client/features/review/domain/command/book_reviews_command.dart';
import 'package:book_store_client/features/review/domain/command/create_review_command.dart';
import 'package:book_store_client/features/review/domain/command/delete_review_command.dart';
import 'package:book_store_client/features/review/domain/command/update_review_command.dart';
import 'package:book_store_client/features/review/domain/model/review_model.dart';
import 'package:book_store_client/features/review/domain/repository/review_repository.dart';

class RestReviewRepository implements ReviewRepository {
  final RestReviewUtil _util;

  new(this._util);

  @override
  Future<Result<ReviewModel>> createReview(CreateReviewCommand command) async {
    return _util.createReview(command);
  }

  @override
  Future<Result> deleteReview(DeleteReviewCommand command) async {
    return _util.deleteReview(command);
  }

  @override
  Future<Result<List<ReviewModel>>> getBookReviews(
    BookReviewsCommand command,
  ) async {
    return _util.getBookReviews(command);
  }

  @override
  Future<Result<ReviewModel?>> getUserReviewAtBook(
    BookReviewsCommand command,
  ) async {
    return _util.getUserReviewAtBook(command);
  }

  @override
  Future<Result<List<ReviewModel>>> getUserReviews() async {
    return _util.getUserReviews();
  }

  @override
  Future<Result<ReviewModel>> updateReview(UpdateReviewCommand command) async {
    return _util.updateReview(command);
  }
}
