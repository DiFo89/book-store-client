import 'package:book_store_client/features/profile/data/repository/rest_user_repository.dart';
import 'package:book_store_client/features/profile/data/rest/mapper/rest_user_mapper.dart';
import 'package:book_store_client/features/profile/data/rest/rest_user_util.dart';
import 'package:book_store_client/features/profile/data/rest/service/rest_user_service.dart';
import 'package:book_store_client/features/profile/domain/repository/user_repository.dart';
import 'package:book_store_client/features/profile/domain/use_case/profile_use_case.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:get_it/get_it.dart';

void registerProfile(GetIt getIt) {
  getIt.registerSingleton(RestUserService(getIt()));
  getIt.registerSingleton(RestUserMapper());
  getIt.registerSingleton(RestUserUtil(getIt(), getIt()));
  getIt.registerSingleton<UserRepository>(RestUserRepository(getIt()));
  getIt.registerSingleton(ProfileUseCase(getIt()));
  getIt.registerFactory(() => ProfileBloc(getIt()));
}
