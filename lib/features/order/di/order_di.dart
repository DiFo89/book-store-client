import 'package:book_store_client/features/order/data/rest/mapper/rest_order_item_mapper.dart';
import 'package:get_it/get_it.dart';

import '../data/repository/rest_order_repository.dart';
import '../data/rest/mapper/rest_order_mapper.dart';
import '../data/rest/rest_order_util.dart';
import '../data/rest/service/rest_order_service.dart';
import '../domain/repository/order_repository.dart';
import '../domain/use_case/order_use_case.dart';
import '../presentation/bloc/order_bloc.dart';

void registerOrder(GetIt getIt) {
  getIt.registerSingleton(RestOrderService(getIt()));
  getIt.registerSingleton(RestOrderItemMapper(getIt()));
  getIt.registerSingleton(RestOrderMapper(getIt()));
  getIt.registerSingleton(RestOrderUtil(getIt(), getIt()));
  getIt.registerSingleton<OrderRepository>(RestOrderRepository(getIt()));
  getIt.registerSingleton(OrderUseCase(getIt()));
  getIt.registerFactory(() => OrderBloc(getIt()));
}
