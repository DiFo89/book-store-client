import 'package:book_store_client/features/profile/data/rest/model/rest_user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rest_review_model.g.dart';

@JsonSerializable()
class RestReviewModel {
  final int id;
  final String title;
  final String comment;
  final RestUserModel user;
  final int rating;
  final String createdAt;
  final String updatedAt;

  new({
    required this.id,
    required this.title,
    required this.comment,
    required this.user,
    required this.rating,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RestReviewModel.fromJson(Map<String, dynamic> json) =>
      _$RestReviewModelFromJson(json);

  static List<RestReviewModel> fromJsonList(List list) {
    return list.map((el) => RestReviewModel.fromJson(el)).toList();
  }
}
