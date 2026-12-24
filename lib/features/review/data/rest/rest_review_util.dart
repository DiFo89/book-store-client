import 'package:book_store_client/features/review/data/rest/mapper/rest_review_mapper.dart';
import 'package:book_store_client/features/review/data/rest/service/rest_review_service.dart';

import '../../../../core/common/response_model.dart';
import '../../domain/command/book_reviews_command.dart';
import '../../domain/command/create_review_command.dart';
import '../../domain/command/delete_review_command.dart';
import '../../domain/command/update_review_command.dart';
import '../../domain/model/review_model.dart';

class RestReviewUtil {
  final RestReviewService _service;
  final RestReviewMapper _mapper;

  new(this._service, this._mapper);

  Future<Result<ReviewModel>> createReview(CreateReviewCommand command) async {
    final response = await _service.createReview(
      _mapper.toCreateReviewRequest(command),
    );
    return response.map((el) => _mapper.fromReviewResponse(el));
  }

  Future<Result<ReviewModel>> updateReview(UpdateReviewCommand command) async {
    final response = await _service.updateReview(
      _mapper.toUpdateReviewRequest(command),
    );
    return response.map((el) => _mapper.fromReviewResponse(el));
  }

  Future<Result> deleteReview(DeleteReviewCommand command) async {
    return _service.deleteReview(_mapper.toDeleteReviewRequest(command));
  }

  Future<Result<List<ReviewModel>>> getUserReviews() async {
    final response = await _service.getUserReviews();
    return response.map((el) => _mapper.fromResponseList(el));
  }

  Future<Result<List<ReviewModel>>> getBookReviews(
    BookReviewsCommand command,
  ) async {
    final response = await _service.getBookReviews(
      _mapper.toBookReviewsRequest(command),
    );
    return response.map((el) => _mapper.fromResponseList(el));
  }

  Future<Result<ReviewModel?>> getUserReviewAtBook(
    BookReviewsCommand command,
  ) async {
    final response = await _service.getUserReviewAtBook(
      _mapper.toBookReviewsRequest(command),
    );
    return response.map(
      (el) => el == null ? null : _mapper.fromReviewResponse(el),
    );
  }
}
