import '../../../domain/model/book_model.dart';
import '../model/rest_book_model.dart';
import 'rest_author_mapper.dart';
import 'rest_genre_mapper.dart';
import 'rest_publisher_mapper.dart';

class RestBookMapper {
  final RestAuthorMapper _authorMapper;
  final RestPublisherMapper _publisherMapper;
  final RestGenreMapper _genreMapper;

  new(this._authorMapper, this._publisherMapper, this._genreMapper);

  BookModel fromBookResponse(RestBookModel model) {
    return BookModel(
      id: model.id,
      title: model.title,
      authors: _authorMapper.fromAuthorResponseList(model.authors),
      genres: _genreMapper.fromGenreResponseList(model.genres),
      publisher: _publisherMapper.fromPublisherResponse(model.publisher),
      previewUrl: model.bookPreviewUrl,
    );
  }

  List<BookModel> fromBookResponseList(List<RestBookModel> list) {
    return list.map((el) => fromBookResponse(el)).toList();
  }
}
