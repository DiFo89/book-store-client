import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:book_store_client/features/review/domain/command/book_reviews_command.dart';
import 'package:book_store_client/features/review/domain/use_case/review_use_case.dart';
import 'package:book_store_client/features/review/presentation/bloc/book_reviews/book_reviews_event.dart';
import 'package:book_store_client/features/review/presentation/bloc/book_reviews/book_reviews_state.dart';

class BookReviewsBloc extends Bloc<BookReviewsEvent, BookReviewsState> {
  final ReviewUseCase _useCase;
  BookReviewsBloc(this._useCase) : super(BookReviewsStateInitial()) {
    on<BookReviewsEventFetch>(_onBookReviewsEventFetch);
  }

  Future<void> _onBookReviewsEventFetch(
    BookReviewsEventFetch event,
    Emitter<BookReviewsState> emit,
  ) async {
    emit(BookReviewsStateLoding());
    final response = await _useCase.getBookReviews(
      BookReviewsCommand(bookId: event.bookId),
    );
    response.when(
      success: (data) {
        emit(BookReviewsStateLoaded(reviews: data));
      },
      failure: (error) {
        emit(BookReviewsStateError(message: error.displayMessage));
      },
    );
  }
}
