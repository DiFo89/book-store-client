// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_publisher_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestPublisherModel _$RestPublisherModelFromJson(Map<String, dynamic> json) =>
    RestPublisherModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$RestPublisherModelToJson(RestPublisherModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
