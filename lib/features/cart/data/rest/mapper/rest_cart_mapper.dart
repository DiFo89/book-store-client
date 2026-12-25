import 'package:book_store_client/features/cart/data/rest/mapper/rest_cart_item_mapper.dart';
import 'package:book_store_client/features/cart/data/rest/model/rest_cart_model.dart';
import 'package:book_store_client/features/cart/data/rest/request/rest_create_cart_item_request.dart';
import 'package:book_store_client/features/cart/domain/command/create_cart_item_command.dart';
import 'package:book_store_client/features/cart/domain/model/cart_model.dart';

class RestCartMapper {
  final RestCartItemMapper _itemMapper;

  new(this._itemMapper);

  CartModel fromResponse(RestCartModel model) {
    return CartModel(
      id: model.id,
      userId: model.userId,
      items: _itemMapper.fromResponseList(model.items),
      totalAmount: model.totalAmount,
      totalItems: model.totalItems,
    );
  }

  RestCreateCartItemRequest toCreateCartItemRequest(
    CreateCartItemCommand command,
  ) {
    return RestCreateCartItemRequest(
      bookId: command.bookId,
      quantity: command.quantity,
    );
  }
}
