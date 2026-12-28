import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:book_store_client/features/order/domain/model/order_model.dart';
import 'package:book_store_client/features/order/domain/use_case/order_use_case.dart';
import 'package:book_store_client/features/order/presentation/bloc/order_event.dart';
import 'package:book_store_client/features/order/presentation/bloc/order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderUseCase _useCase;

  OrderBloc(this._useCase) : super(OrderStateInitial()) {
    on<OrderEventFetch>(_onOrderEventFetch);
    on<OrderEventCreateOrder>(_onOrderEventCreateOrder);
  }

  Future<void> _onOrderEventFetch(
    OrderEventFetch event,
    Emitter<OrderState> emit,
  ) async {
    final List<OrderModel>? prevOrder = state is OrderStateWithData
        ? (state as OrderStateWithData).orders
        : null;
    emit(OrderStateLoading(orders: prevOrder));
    final response = await _useCase.getOrders();

    response.when(
      success: (data) {
        emit(OrderStateLoaded(orders: data));
      },
      failure: (error) {
        emit(OrderStateError(message: error.displayMessage, orders: prevOrder));
      },
    );
  }

  Future<void> _onOrderEventCreateOrder(
    OrderEventCreateOrder event,
    Emitter<OrderState> emit,
  ) async {
    final List<OrderModel>? prevOrder = state is OrderStateWithData
        ? (state as OrderStateWithData).orders
        : null;
    emit(OrderStateLoading(orders: prevOrder));
    final response = await _useCase.createOrder();

    response.when(
      success: (data) {
        emit(OrderStateLoaded(orders: [...(prevOrder ?? []), data]));
      },
      failure: (error) {
        emit(OrderStateError(message: error.displayMessage, orders: prevOrder));
      },
    );
  }
}
