import 'package:equatable/equatable.dart';

import '../../domain/model/order_model.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  List<OrderModel>? get ordersOrNull;
}

class OrderStateInitial extends OrderState {
  @override
  List<Object?> get props => [];

  @override
  List<OrderModel>? get ordersOrNull => null;
}

abstract class OrderStateWithData extends OrderState {
  final List<OrderModel>? orders;
  const OrderStateWithData({this.orders});

  @override
  List<Object?> get props => [orders];

  @override
  List<OrderModel>? get ordersOrNull => orders;
}

class OrderStateLoading extends OrderStateWithData {
  const OrderStateLoading({super.orders});
}

class OrderStateLoaded extends OrderStateWithData {
  const OrderStateLoaded({required List<OrderModel> super.orders});
}

class OrderStateError extends OrderStateWithData {
  final String message;
  const OrderStateError({required this.message, super.orders});

  @override
  List<Object?> get props => [message, orders];
}
