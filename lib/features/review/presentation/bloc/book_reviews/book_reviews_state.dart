import 'package:book_store_client/features/review/domain/model/review_model.dart';
import 'package:equatable/equatable.dart';

abstract class BookReviewsState extends Equatable {}

class BookReviewsStateInitial extends BookReviewsState {
  @override
  List<Object?> get props => [];
}

class BookReviewsStateLoding extends BookReviewsState {
  @override
  List<Object?> get props => [];
}

class BookReviewsStateError extends BookReviewsState {
  final String message;

  new({required this.message});

  @override
  List<Object?> get props => [message];
}

class BookReviewsStateLoaded extends BookReviewsState {
  final List<ReviewModel> reviews;

  new({required this.reviews});

  @override
  List<Object?> get props => [reviews];
}
