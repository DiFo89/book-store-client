import 'package:json_annotation/json_annotation.dart';

part 'rest_create_review_request.g.dart';

@JsonSerializable()
class RestCreateReviewRequest {
  final String title;
  final String comment;
  final int bookId;
  final int rating;

  new({
    required this.title,
    required this.comment,
    required this.bookId,
    required this.rating,
  });

  Map<String, dynamic> get toBody => _$RestCreateReviewRequestToJson(this);
}
