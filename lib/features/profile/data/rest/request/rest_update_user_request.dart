import 'package:json_annotation/json_annotation.dart';

part 'rest_update_user_request.g.dart';

@JsonSerializable()
class RestUpdateUserRequest {
  final String firstName;
  final String? lastName;
  final String? secondName;
  final String? email;

  new({
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
  });
  Map<String, dynamic> get toJson => _$RestUpdateUserRequestToJson(this);
}
