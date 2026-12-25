import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/book/domain/model/book_model.dart';
import 'package:book_store_client/features/book/domain/repository/book_repository.dart';

class BookUseCase {
  final BookRepository _repository;

  BookUseCase(this._repository);

  Future<Result<List<BookModel>>> getBooks() async {
    return _repository.getBooks();
  }
}
