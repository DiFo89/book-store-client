import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/shared_prefs_local_authorization_util.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_save_in_cache_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:book_store_client/features/authorization/domain/repository/local_authorization_repository.dart';

class SharedPrefsLocalAuthorizationRepository
    extends LocalAuthorizationRepository {
  final SharedPrefsLocalAuthorizationUtil _util;

  new(this._util);

  @override
  Future<Result<AuthorizationModel?>> getAuthorization() {
    return _util.getAuthorization();
  }

  @override
  Future<Result<dynamic>> saveAuthorization(
    AuthorizationSaveInCacheCommand command,
  ) {
    return _util.saveAuthorization(command);
  }

  @override
  Future<Result<dynamic>> clearAuthorization() {
    return _util.clearAuthorization();
  }
}
