import 'package:json_annotation/json_annotation.dart';

part 'rest_user_model.g.dart';

@JsonSerializable()
class RestUserModel {
  final int id;

  final String firstName;

  final String? lastName;

  final String? secondName;

  final String email;

  final String login;

  final String? avatarUrl;

  new({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
    required this.login,
    required this.avatarUrl,
  });

  factory RestUserModel.fromJson(Map<String, dynamic> json) =>
      _$RestUserModelFromJson(json);
}
