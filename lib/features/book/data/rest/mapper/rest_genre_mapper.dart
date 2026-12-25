import 'package:book_store_client/features/book/data/rest/model/rest_genre_model.dart';
import 'package:book_store_client/features/book/domain/model/genre_model.dart';

class RestGenreMapper {
  GenreModel fromGenreResponse(RestGenreModel model) {
    return GenreModel(id: model.id, name: model.name);
  }

  List<GenreModel> fromGenreResponseList(List<RestGenreModel> list) {
    return list.map((el) => fromGenreResponse(el)).toList();
  }
}
