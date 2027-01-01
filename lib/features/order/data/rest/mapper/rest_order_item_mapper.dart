import 'package:book_store_client/features/book/data/rest/mapper/rest_book_mapper.dart';
import 'package:book_store_client/features/order/data/rest/model/rest_order_item_model.dart';
import 'package:book_store_client/features/order/domain/model/order_item_model.dart';

class RestOrderItemMapper {
  final RestBookMapper _bookMapper;

  new(this._bookMapper);
  OrderItemModel fromResponse(RestOrderItemModel model) {
    return OrderItemModel(
      id: model.id,
      book: _bookMapper.fromBookResponse(model.book),
      bookTitle: model.bookTitle,
      price: model.unitPrice,
      quantity: model.quantity,
    );
  }

  List<OrderItemModel> fromResponseList(List list) {
    return list.map((el) => fromResponse(el)).toList();
  }
}
