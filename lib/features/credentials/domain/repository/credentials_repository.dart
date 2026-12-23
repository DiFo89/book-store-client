import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/credentials/domain/command/credentials_save_command.dart';
import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';

abstract class CredentialsRepository {
  Future<Result> saveCreditials(CredentialsSaveCommand command);
  Future<Result<CredentialsModel?>> getCredentials();
  Future<Result> removeCredentials();
}
