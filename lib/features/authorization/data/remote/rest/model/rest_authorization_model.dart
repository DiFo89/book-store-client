import 'package:json_annotation/json_annotation.dart';

part 'rest_authorization_model.g.dart';

@JsonSerializable()
class RestAuthorizationModel {
  final String token;

  new({required this.token});

  factory RestAuthorizationModel.fromJson(Map<String, dynamic> json) =>
      _$RestAuthorizationModelFromJson(json);
}
