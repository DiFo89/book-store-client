import 'package:book_store_client/features/book/data/rest/model/rest_publisher_model.dart';
import 'package:book_store_client/features/book/domain/model/publisher_model.dart';

class RestPublisherMapper {
  PublisherModel? fromPublisherResponse(RestPublisherModel? model) {
    if (model == null) {
      return null;
    }
    return PublisherModel(id: model.id, name: model.name);
  }
}
