// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestReviewModel _$RestReviewModelFromJson(Map<String, dynamic> json) =>
    RestReviewModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      comment: json['comment'] as String,
      user: RestUserModel.fromJson(json['user'] as Map<String, dynamic>),
      rating: (json['rating'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$RestReviewModelToJson(RestReviewModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'comment': instance.comment,
      'user': instance.user,
      'rating': instance.rating,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
