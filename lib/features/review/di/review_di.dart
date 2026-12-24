import 'package:book_store_client/features/review/presentation/bloc/book_reviews/book_reviews_bloc.dart';
import 'package:get_it/get_it.dart';

import '../data/repository/rest_review_repository.dart';
import '../data/rest/mapper/rest_review_mapper.dart';
import '../data/rest/rest_review_util.dart';
import '../data/rest/service/rest_review_service.dart';
import '../domain/repository/review_repository.dart';
import '../domain/use_case/review_use_case.dart';

void registerReview(GetIt getIt) {
  getIt.registerSingleton(RestReviewService(getIt()));
  getIt.registerSingleton(RestReviewMapper(getIt()));
  getIt.registerSingleton(RestReviewUtil(getIt(), getIt()));
  getIt.registerSingleton<ReviewRepository>(RestReviewRepository(getIt()));
  getIt.registerSingleton(ReviewUseCase(getIt()));
  getIt.registerFactory(() => BookReviewsBloc(getIt()));
}
