// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestBookModel _$RestBookModelFromJson(Map<String, dynamic> json) =>
    RestBookModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      authors: (json['authors'] as List<dynamic>)
          .map((e) => RestAuthorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      genres: (json['genres'] as List<dynamic>)
          .map((e) => RestGenreModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      publisher: json['publisher'] == null
          ? null
          : RestPublisherModel.fromJson(
              json['publisher'] as Map<String, dynamic>,
            ),
      bookPreviewUrl: json['bookPreviewUrl'] as String,
    );

Map<String, dynamic> _$RestBookModelToJson(RestBookModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'authors': instance.authors,
      'genres': instance.genres,
      'publisher': instance.publisher,
      'bookPreviewUrl': instance.bookPreviewUrl,
    };
