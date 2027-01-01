// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_author_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestAuthorModel _$RestAuthorModelFromJson(Map<String, dynamic> json) =>
    RestAuthorModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String?,
      secondName: json['secondName'] as String?,
    );

Map<String, dynamic> _$RestAuthorModelToJson(RestAuthorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'secondName': instance.secondName,
    };
