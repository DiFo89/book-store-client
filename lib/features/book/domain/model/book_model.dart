import 'author_model.dart';
import 'genre_model.dart';
import 'publisher_model.dart';

class BookModel {
  final int id;
  final String title;
  final List<AuthorModel> authors;
  final List<GenreModel> genres;
  final PublisherModel? publisher;
  final String previewUrl;

  new({
    required this.id,
    required this.title,
    required this.authors,
    required this.genres,
    required this.publisher,
    required this.previewUrl,
  });
}
