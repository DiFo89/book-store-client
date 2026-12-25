import 'package:book_store_client/features/cart/domain/repository/cart_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/create_cart_item_command.dart';
import '../model/cart_model.dart';

class CartUseCase {
  final CartRepository _repository;

  new(this._repository);

  Future<Result<CartModel>> getCart() async {
    return _repository.getCart();
  }

  Future<Result<CartModel>> addItemToCart(CreateCartItemCommand command) async {
    return _repository.addItemToCart(command);
  }
}
