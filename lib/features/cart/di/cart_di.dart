import 'package:book_store_client/features/cart/data/rest/mapper/rest_cart_item_mapper.dart';
import 'package:get_it/get_it.dart';

import '../data/repository/rest_cart_repository.dart';
import '../data/rest/mapper/rest_cart_mapper.dart';
import '../data/rest/rest_cart_util.dart';
import '../data/rest/service/rest_cart_service.dart';
import '../domain/repository/cart_repository.dart';
import '../domain/use_case/cart_use_case.dart';
import '../presentation/bloc/cart_bloc.dart';

void registerCart(GetIt getIt) {
  getIt.registerSingleton(RestCartService(getIt()));
  getIt.registerSingleton(RestCartItemMapper(getIt()));
  getIt.registerSingleton(RestCartMapper(getIt()));
  getIt.registerSingleton(RestCartUtil(getIt(), getIt()));
  getIt.registerSingleton<CartRepository>(RestCartRepository(getIt()));
  getIt.registerSingleton(CartUseCase(getIt()));
  getIt.registerFactory(() => CartBloc(getIt()));
}
