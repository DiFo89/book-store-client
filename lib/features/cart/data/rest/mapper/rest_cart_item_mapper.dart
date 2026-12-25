import 'package:book_store_client/features/book/data/rest/mapper/rest_book_mapper.dart';
import 'package:book_store_client/features/cart/data/rest/model/rest_cart_item_model.dart';
import 'package:book_store_client/features/cart/domain/model/cart_item_model.dart';

class RestCartItemMapper {
  final RestBookMapper _bookMapper;

  new(this._bookMapper);
  CartItemModel fromResponse(RestCartItemModel model) {
    return CartItemModel(
      id: model.id,
      book: _bookMapper.fromBookResponse(model.book),
      quantity: model.quantity,
      cartId: model.cartId,
    );
  }

  List<CartItemModel> fromResponseList(List list) {
    return list.map((el) => fromResponse(el)).toList();
  }
}
