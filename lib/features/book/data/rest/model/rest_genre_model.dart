import 'package:json_annotation/json_annotation.dart';

part 'rest_genre_model.g.dart';

@JsonSerializable()
class RestGenreModel {
  final int id;
  final String name;

  new({required this.id, required this.name});

  factory RestGenreModel.fromJson(Map<String, dynamic> json) =>
      _$RestGenreModelFromJson(json);
}
