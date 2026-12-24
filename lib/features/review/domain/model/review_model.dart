import 'package:book_store_client/features/profile/domain/model/user_model.dart';

class ReviewModel {
  final int id;
  final String title;
  final String comment;
  final UserModel user;
  final int rating;
  final DateTime createdAt;
  final DateTime updatedAt;

  new({
    required this.id,
    required this.title,
    required this.comment,
    required this.user,
    required this.rating,
    required this.createdAt,
    required this.updatedAt,
  });
}
