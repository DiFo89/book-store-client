import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';

import '../command/authorization_save_in_cache_command.dart';

abstract class LocalAuthorizationRepository {
  Future<Result<AuthorizationModel?>> getAuthorization();

  Future<Result<dynamic>> saveAuthorization(
    AuthorizationSaveInCacheCommand command,
  );
  Future<Result> clearAuthorization();
}
