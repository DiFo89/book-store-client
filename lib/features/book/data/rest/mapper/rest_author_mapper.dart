import 'package:book_store_client/features/book/data/rest/model/rest_author_model.dart';

import '../../../domain/model/author_model.dart';

class RestAuthorMapper {
  AuthorModel fromAuthorResponse(RestAuthorModel model) {
    return AuthorModel(
      id: model.id,
      firstName: model.firstName,
      lastName: model.lastName,
      secondName: model.secondName,
    );
  }

  List<AuthorModel> fromAuthorResponseList(List<RestAuthorModel> list) {
    return list.map((el) => fromAuthorResponse(el)).toList();
  }
}
