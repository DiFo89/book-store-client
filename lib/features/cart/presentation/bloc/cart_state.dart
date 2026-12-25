import 'package:equatable/equatable.dart';

import '../../domain/model/cart_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  CartModel? get cartOrNull;
}

class CartStateInitial extends CartState {
  @override
  List<Object?> get props => [];

  @override
  CartModel? get cartOrNull => null;
}

abstract class CartStateWithData extends CartState {
  final CartModel? cart;
  const CartStateWithData({this.cart});

  @override
  List<Object?> get props => [cart];

  @override
  CartModel? get cartOrNull => cart;
}

class CartStateLoading extends CartStateWithData {
  const CartStateLoading({super.cart});
}

class CartStateLoaded extends CartStateWithData {
  const CartStateLoaded({required CartModel super.cart});
}

class CartStateError extends CartStateWithData {
  final String message;
  const CartStateError({required this.message, super.cart});

  @override
  List<Object?> get props => [message, cart];
}
