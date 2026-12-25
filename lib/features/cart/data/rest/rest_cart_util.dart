import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/cart/data/rest/mapper/rest_cart_mapper.dart';
import 'package:book_store_client/features/cart/data/rest/service/rest_cart_service.dart';
import 'package:book_store_client/features/cart/domain/command/create_cart_item_command.dart';
import 'package:book_store_client/features/cart/domain/model/cart_model.dart';

class RestCartUtil {
  final RestCartService _service;
  final RestCartMapper _mapper;

  new(this._service, this._mapper);

  Future<Result<CartModel>> getCart() async {
    final response = await _service.getCart();

    return response.map((el) => _mapper.fromResponse(el));
  }

  Future<Result<CartModel>> addCartItem(CreateCartItemCommand command) async {
    final response = await _service.addCartItem(
      _mapper.toCreateCartItemRequest(command),
    );

    return response.map((el) => _mapper.fromResponse(el));
  }
}
