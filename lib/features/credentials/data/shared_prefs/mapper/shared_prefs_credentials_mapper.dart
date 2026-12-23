import 'package:book_store_client/features/credentials/data/shared_prefs/model/shared_prefs_credentials_model.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/request/shared_prefs_credentials_save_request.dart';
import 'package:book_store_client/features/credentials/domain/command/credentials_save_command.dart';
import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';

class SharedPrefsCredentialsMapper {
  CredentialsModel? fromCredentialsResponse(
    SharedPrefsCredentialsModel? model,
  ) {
    if (model == null) {
      return null;
    }
    return CredentialsModel(login: model.login, password: model.password);
  }

  SharedPrefsCredentialsSaveRequest toSharedPrefsSaveRequest(
    CredentialsSaveCommand command,
  ) {
    return SharedPrefsCredentialsSaveRequest(
      login: command.login,
      password: command.password,
    );
  }
}
