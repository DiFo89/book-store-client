import 'package:book_store_client/features/credentials/domain/repository/credentials_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/credentials_save_command.dart';
import '../model/credentials_model.dart';

class CredentialsUseCase {
  final CredentialsRepository _repository;

  new({required this._repository});

  Future<Result> saveCreditials(CredentialsSaveCommand command) {
    return _repository.saveCreditials(command);
  }

  Future<Result<CredentialsModel?>> getCredentials() {
    return _repository.getCredentials();
  }

  Future<Result> removeCredentials() {
    return _repository.removeCredentials();
  }
}
