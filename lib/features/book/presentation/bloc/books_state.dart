import 'package:book_store_client/features/book/domain/model/book_model.dart';
import 'package:equatable/equatable.dart';

abstract class BooksState extends Equatable {}

class BooksStateInitial extends BooksState {
  @override
  List<Object?> get props => [];
}

class BooksStateLoading extends BooksState {
  @override
  List<Object?> get props => [];
}

class BooksStateError extends BooksState {
  final String message;

  new({required this.message});

  @override
  List<Object?> get props => [message];
}

class BooksStateLoaded extends BooksState {
  final List<BookModel> books;

  new({required this.books});

  @override
  List<Object?> get props => [books];
}
