import 'package:book_store_client/features/profile/data/rest/mapper/rest_user_mapper.dart';
import 'package:book_store_client/features/review/data/rest/model/rest_review_model.dart';
import 'package:book_store_client/features/review/data/rest/request/rest_book_reviews_request.dart';
import 'package:book_store_client/features/review/domain/command/book_reviews_command.dart';
import 'package:book_store_client/features/review/domain/model/review_model.dart';

import '../../../domain/command/create_review_command.dart';
import '../../../domain/command/delete_review_command.dart';
import '../../../domain/command/update_review_command.dart';
import '../request/rest_create_review_request.dart';
import '../request/rest_delete_review_request.dart';
import '../request/rest_update_review_request.dart';

class RestReviewMapper {
  final RestUserMapper _userMapper;

  new(this._userMapper);

  ReviewModel fromReviewResponse(RestReviewModel model) {
    return ReviewModel(
      id: model.id,
      title: model.title,
      comment: model.comment,
      user: _userMapper.fromUserResponse(model.user),
      rating: model.rating,
      createdAt: DateTime.parse(model.createdAt),
      updatedAt: DateTime.parse(model.updatedAt),
    );
  }

  RestBookReviewsRequest toBookReviewsRequest(BookReviewsCommand command) {
    return RestBookReviewsRequest(bookId: command.bookId);
  }

  RestCreateReviewRequest toCreateReviewRequest(CreateReviewCommand command) {
    return RestCreateReviewRequest(
      title: command.title,
      comment: command.comment,
      bookId: command.bookId,
      rating: command.rating,
    );
  }

  RestUpdateReviewRequest toUpdateReviewRequest(UpdateReviewCommand command) {
    return RestUpdateReviewRequest(
      id: command.id,
      title: command.title,
      comment: command.comment,
      bookId: command.bookId,
      rating: command.rating,
    );
  }

  RestDeleteReviewRequest toDeleteReviewRequest(DeleteReviewCommand command) {
    return RestDeleteReviewRequest(reviewId: command.reviewId);
  }

  List<ReviewModel> fromResponseList(List<RestReviewModel> list) {
    return list.map((el) => fromReviewResponse(el)).toList();
  }
}
