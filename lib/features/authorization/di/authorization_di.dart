import 'package:get_it/get_it.dart';

import '../presentation/bloc/authorization_bloc.dart';

void registerAuthorization(GetIt getIt) {
  getIt.registerFactory(() => AuthorizationBloc());
}
