import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/cart/data/rest/rest_cart_util.dart';
import 'package:book_store_client/features/cart/domain/command/create_cart_item_command.dart';
import 'package:book_store_client/features/cart/domain/model/cart_model.dart';
import 'package:book_store_client/features/cart/domain/repository/cart_repository.dart';

class RestCartRepository implements CartRepository {
  final RestCartUtil _util;

  new(this._util);

  @override
  Future<Result<CartModel>> addItemToCart(CreateCartItemCommand command) async {
    return _util.addCartItem(command);
  }

  @override
  Future<Result<CartModel>> getCart() async {
    return _util.getCart();
  }
}
