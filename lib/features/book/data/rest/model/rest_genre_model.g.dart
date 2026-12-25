// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_genre_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestGenreModel _$RestGenreModelFromJson(Map<String, dynamic> json) =>
    RestGenreModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$RestGenreModelToJson(RestGenreModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
