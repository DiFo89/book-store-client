import 'package:json_annotation/json_annotation.dart';

part 'rest_publisher_model.g.dart';

@JsonSerializable()
class RestPublisherModel {
  final int id;
  final String name;

  new({required this.id, required this.name});

  factory RestPublisherModel.fromJson(Map<String, dynamic> json) =>
      _$RestPublisherModelFromJson(json);
}
