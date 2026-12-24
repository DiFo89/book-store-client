import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:dio/dio.dart';

import '../../../../../core/common/response_model.dart';
import '../model/rest_review_model.dart';
import '../request/rest_book_reviews_request.dart';
import '../request/rest_create_review_request.dart';
import '../request/rest_delete_review_request.dart';
import '../request/rest_update_review_request.dart';

class RestReviewService {
  final Dio _dio;

  new(this._dio);

  Future<Result<RestReviewModel>> createReview(
    RestCreateReviewRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(UrlStore.reviews, data: request.toBody);
      return Result.success(RestReviewModel.fromJson(response.data));
    });
  }

  Future<Result<RestReviewModel>> updateReview(
    RestUpdateReviewRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.patch(UrlStore.reviews, data: request.toBody);
      return Result.success(RestReviewModel.fromJson(response.data));
    });
  }

  Future<Result> deleteReview(RestDeleteReviewRequest request) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      await _dio.delete(UrlStore.review(request.reviewId));
      return Result.success(null);
    });
  }

  Future<Result<List<RestReviewModel>>> getUserReviews() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(UrlStore.reviewsByUser);
      return Result.success(RestReviewModel.fromJsonList(response.data));
    });
  }

  Future<Result<List<RestReviewModel>>> getBookReviews(
    RestBookReviewsRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(
        UrlStore.reviewsByBook,
        queryParameters: request.toQueryParams,
      );
      return Result.success(RestReviewModel.fromJsonList(response.data));
    });
  }

  Future<Result<RestReviewModel?>> getUserReviewAtBook(
    RestBookReviewsRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.post(
        UrlStore.reviewByBookAndUser,
        queryParameters: request.toQueryParams,
      );
      return Result.success(RestReviewModel.fromJson(response.data));
    });
  }
}
