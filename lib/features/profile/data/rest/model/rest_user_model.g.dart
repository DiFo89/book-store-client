// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestUserModel _$RestUserModelFromJson(Map<String, dynamic> json) =>
    RestUserModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String?,
      secondName: json['secondName'] as String?,
      email: json['email'] as String,
      login: json['login'] as String,
      avatarUrl: json['avatarUrl'] as String?,
    );

Map<String, dynamic> _$RestUserModelToJson(RestUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'secondName': instance.secondName,
      'email': instance.email,
      'login': instance.login,
      'avatarUrl': instance.avatarUrl,
    };
