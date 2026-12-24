// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_update_review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestUpdateReviewRequest _$RestUpdateReviewRequestFromJson(
  Map<String, dynamic> json,
) => RestUpdateReviewRequest(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  comment: json['comment'] as String,
  bookId: (json['bookId'] as num).toInt(),
  rating: (json['rating'] as num).toInt(),
);

Map<String, dynamic> _$RestUpdateReviewRequestToJson(
  RestUpdateReviewRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'comment': instance.comment,
  'bookId': instance.bookId,
  'rating': instance.rating,
};
