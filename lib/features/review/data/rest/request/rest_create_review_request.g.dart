// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_create_review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestCreateReviewRequest _$RestCreateReviewRequestFromJson(
  Map<String, dynamic> json,
) => RestCreateReviewRequest(
  title: json['title'] as String,
  comment: json['comment'] as String,
  bookId: (json['bookId'] as num).toInt(),
  rating: (json['rating'] as num).toInt(),
);

Map<String, dynamic> _$RestCreateReviewRequestToJson(
  RestCreateReviewRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'comment': instance.comment,
  'bookId': instance.bookId,
  'rating': instance.rating,
};
