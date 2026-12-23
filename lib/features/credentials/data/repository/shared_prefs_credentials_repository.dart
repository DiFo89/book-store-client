import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/shared_prefs_credentials_util.dart';
import 'package:book_store_client/features/credentials/domain/command/credentials_save_command.dart';
import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';
import 'package:book_store_client/features/credentials/domain/repository/credentials_repository.dart';

class SharedPrefsCredentialsRepository implements CredentialsRepository {
  final SharedPrefsCredentialsUtil _util;

  new(this._util);
  @override
  Future<Result<dynamic>> removeCredentials() {
    return _util.removeCredentials();
  }

  @override
  Future<Result<CredentialsModel?>> getCredentials() {
    return _util.getCredentials();
  }

  @override
  Future<Result<dynamic>> saveCreditials(CredentialsSaveCommand command) {
    return _util.saveCredentials(command);
  }
}
