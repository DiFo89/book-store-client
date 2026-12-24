import 'package:book_store_client/features/review/domain/repository/review_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/book_reviews_command.dart';
import '../command/create_review_command.dart';
import '../command/delete_review_command.dart';
import '../command/update_review_command.dart';
import '../model/review_model.dart';

class ReviewUseCase {
  final ReviewRepository _repository;

  new(this._repository);

  Future<Result<ReviewModel>> createReview(CreateReviewCommand command) async {
    return _repository.createReview(command);
  }

  Future<Result<ReviewModel>> updateReview(UpdateReviewCommand command) async {
    return _repository.updateReview(command);
  }

  Future<Result> deleteReview(DeleteReviewCommand command) async {
    return _repository.deleteReview(command);
  }

  Future<Result<List<ReviewModel>>> getUserReviews() async {
    return _repository.getUserReviews();
  }

  Future<Result<List<ReviewModel>>> getBookReviews(
    BookReviewsCommand command,
  ) async {
    return _repository.getBookReviews(command);
  }

  Future<Result<ReviewModel?>> getUserReviewAtBook(
    BookReviewsCommand command,
  ) async {
    return _repository.getUserReviewAtBook(command);
  }
}
