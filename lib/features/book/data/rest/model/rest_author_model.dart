import 'package:json_annotation/json_annotation.dart';

part 'rest_author_model.g.dart';

@JsonSerializable()
class RestAuthorModel {
  final int id;
  final String firstName;
  final String? lastName;
  final String? secondName;

  new({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.secondName,
  });

  factory RestAuthorModel.fromJson(Map<String, dynamic> json) =>
      _$RestAuthorModelFromJson(json);
}
