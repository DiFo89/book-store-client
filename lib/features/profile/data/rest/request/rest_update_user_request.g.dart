// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_update_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestUpdateUserRequest _$RestUpdateUserRequestFromJson(
  Map<String, dynamic> json,
) => RestUpdateUserRequest(
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String?,
  secondName: json['secondName'] as String?,
  email: json['email'] as String?,
);

Map<String, dynamic> _$RestUpdateUserRequestToJson(
  RestUpdateUserRequest instance,
) => <String, dynamic>{
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'secondName': instance.secondName,
  'email': instance.email,
};
