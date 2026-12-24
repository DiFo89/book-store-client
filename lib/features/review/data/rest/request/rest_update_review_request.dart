import 'package:json_annotation/json_annotation.dart';

part 'rest_update_review_request.g.dart';

@JsonSerializable()
class RestUpdateReviewRequest {
  final int id;
  final String title;
  final String comment;
  final int bookId;
  final int rating;

  new({
    required this.id,
    required this.title,
    required this.comment,
    required this.bookId,
    required this.rating,
  });

  Map<String, dynamic> get toBody => _$RestUpdateReviewRequestToJson(this);
}
