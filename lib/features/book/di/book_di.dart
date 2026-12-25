import 'package:book_store_client/features/book/data/rest/mapper/rest_author_mapper.dart';
import 'package:book_store_client/features/book/data/rest/mapper/rest_genre_mapper.dart';
import 'package:book_store_client/features/book/data/rest/mapper/rest_publisher_mapper.dart';
import 'package:get_it/get_it.dart';

import '../data/repository/rest_book_repository.dart';
import '../data/rest/mapper/rest_book_mapper.dart';
import '../data/rest/rest_book_util.dart';
import '../data/rest/service/rest_book_service.dart';
import '../domain/repository/book_repository.dart';
import '../domain/use_case/book_use_case.dart';
import '../presentation/bloc/books_bloc.dart';

void registerBook(GetIt getIt) {
  getIt.registerSingleton(RestBookService(getIt()));
  getIt.registerSingleton(RestGenreMapper());
  getIt.registerSingleton(RestPublisherMapper());
  getIt.registerSingleton(RestAuthorMapper());
  getIt.registerSingleton(RestBookMapper(getIt(), getIt(), getIt()));
  getIt.registerSingleton(RestBookUtil(getIt(), getIt()));
  getIt.registerSingleton<BookRepository>(RestBookRepository(getIt()));
  getIt.registerSingleton(BookUseCase(getIt()));
  getIt.registerFactory(() => BooksBloc(getIt()));
}
