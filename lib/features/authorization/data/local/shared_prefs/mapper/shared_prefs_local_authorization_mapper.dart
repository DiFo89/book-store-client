import 'package:book_store_client/features/authorization/data/local/shared_prefs/model/shared_prefs_local_authorization_model.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/request/shared_prefs_local_authorization_save_request.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_save_in_cache_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';

class SharedPrefsLocalAuthorizationMapper {
  SharedPrefsLocalAuthorizationSaveRequest toSaveRequest(
    AuthorizationSaveInCacheCommand command,
  ) {
    return SharedPrefsLocalAuthorizationSaveRequest(token: command.token);
  }

  AuthorizationModel? fromAuthorizationResponse(
    SharedPrefsLocalAuthorizationModel? model,
  ) {
    if (model == null) {
      return null;
    }
    return AuthorizationModel(token: model.token);
  }
}
