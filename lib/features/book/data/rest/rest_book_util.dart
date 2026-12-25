import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/book/data/rest/mapper/rest_book_mapper.dart';
import 'package:book_store_client/features/book/data/rest/service/rest_book_service.dart';
import 'package:book_store_client/features/book/domain/model/book_model.dart';

class RestBookUtil {
  final RestBookService _bookService;
  final RestBookMapper _mapper;

  new(this._bookService, this._mapper);

  Future<Result<List<BookModel>>> getBooks() async {
    final response = await _bookService.getBooks();

    return response.map((el) => _mapper.fromBookResponseList(el));
  }
}
