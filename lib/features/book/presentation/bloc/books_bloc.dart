import 'package:book_store_client/features/book/domain/use_case/book_use_case.dart';
import 'package:book_store_client/features/book/presentation/bloc/books_event.dart';
import 'package:book_store_client/features/book/presentation/bloc/books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final BookUseCase _useCase;

  BooksBloc(this._useCase) : super(BooksStateInitial()) {
    on<BooksEventFetch>(_onBooksEventFetch);
  }

  Future<void> _onBooksEventFetch(
    BooksEventFetch event,
    Emitter<BooksState> emit,
  ) async {
    emit(BooksStateLoading());

    final response = await _useCase.getBooks();

    response.when(
      success: (data) {
        emit(BooksStateLoaded(books: data));
      },
      failure: (error) {
        emit(BooksStateError(message: error.displayMessage));
      },
    );
  }
}
