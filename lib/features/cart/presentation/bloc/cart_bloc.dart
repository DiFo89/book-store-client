import 'package:book_store_client/features/cart/domain/command/create_cart_item_command.dart';
import 'package:book_store_client/features/cart/domain/model/cart_model.dart';
import 'package:book_store_client/features/cart/domain/use_case/cart_use_case.dart';
import 'package:book_store_client/features/cart/presentation/bloc/cart_event.dart';
import 'package:book_store_client/features/cart/presentation/bloc/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartUseCase _useCase;

  CartBloc(this._useCase) : super(CartStateInitial()) {
    on<CartEventFetch>(_onCartEventFetch);
    on<CartEventAddItem>(_onCartEventAddItem);
  }

  Future<void> _onCartEventFetch(
    CartEventFetch event,
    Emitter<CartState> emit,
  ) async {
    final CartModel? prevCart = state is CartStateWithData
        ? (state as CartStateWithData).cart
        : null;
    emit(CartStateLoading(cart: prevCart));
    final response = await _useCase.getCart();

    response.when(
      success: (data) {
        emit(CartStateLoaded(cart: data));
      },
      failure: (error) {
        emit(CartStateError(message: error.displayMessage, cart: prevCart));
      },
    );
  }

  Future<void> _onCartEventAddItem(
    CartEventAddItem event,
    Emitter<CartState> emit,
  ) async {
    final CartModel? prevCart = state is CartStateWithData
        ? (state as CartStateWithData).cart
        : null;
    emit(CartStateLoading(cart: prevCart));
    final response = await _useCase.addItemToCart(
      CreateCartItemCommand(bookId: event.bookId, quantity: event.quantity),
    );

    response.when(
      success: (data) {
        emit(CartStateLoaded(cart: data));
      },
      failure: (error) {
        emit(CartStateError(message: error.displayMessage, cart: prevCart));
      },
    );
  }
}
