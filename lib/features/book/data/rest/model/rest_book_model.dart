import 'package:json_annotation/json_annotation.dart';

import 'rest_author_model.dart';
import 'rest_genre_model.dart';
import 'rest_publisher_model.dart';

part 'rest_book_model.g.dart';

@JsonSerializable()
class RestBookModel {
  final int id;
  final String title;
  final List<RestAuthorModel> authors;
  final List<RestGenreModel> genres;
  final RestPublisherModel? publisher;
  final String bookPreviewUrl;

  new({
    required this.id,
    required this.title,
    required this.authors,
    required this.genres,
    required this.publisher,
    required this.bookPreviewUrl,
  });

  factory RestBookModel.fromJson(Map<String, dynamic> json) =>
      _$RestBookModelFromJson(json);

  static List<RestBookModel> fromJsonList(List list) {
    return list.map((el) => RestBookModel.fromJson(el)).toList();
  }
}
