import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/book/data/rest/rest_book_util.dart';
import 'package:book_store_client/features/book/domain/model/book_model.dart';
import 'package:book_store_client/features/book/domain/repository/book_repository.dart';

class RestBookRepository implements BookRepository {
  final RestBookUtil _util;

  new(this._util);

  @override
  Future<Result<List<BookModel>>> getBooks() {
    return _util.getBooks();
  }
}
