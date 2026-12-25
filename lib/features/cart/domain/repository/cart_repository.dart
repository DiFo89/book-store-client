import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/cart/domain/command/create_cart_item_command.dart';
import 'package:book_store_client/features/cart/domain/model/cart_model.dart';

abstract class CartRepository {
  Future<Result<CartModel>> getCart();
  Future<Result<CartModel>> addItemToCart(CreateCartItemCommand command);
}
