import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/book/domain/model/book_model.dart';

abstract class BookRepository {
  Future<Result<List<BookModel>>> getBooks();
}
