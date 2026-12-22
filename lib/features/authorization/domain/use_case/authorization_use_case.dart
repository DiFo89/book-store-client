import 'package:book_store_client/features/authorization/domain/command/authorization_save_in_cache_command.dart';
import 'package:book_store_client/features/authorization/domain/repository/authorization_repository.dart';
import 'package:book_store_client/features/authorization/domain/repository/local_authorization_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/authorization_login_command.dart';
import '../command/authorization_registration_command.dart';
import '../model/authorization_model.dart';

class AuthorizationUseCase {
  final AuthorizationRepository _remoteRepository;
  final LocalAuthorizationRepository _localRepository;

  new(this._remoteRepository, this._localRepository);

  Future<Result<AuthorizationModel>> login(
    AuthorizationLoginCommand command,
  ) async {
    final response = await _remoteRepository.login(command);
    response.when(
      success: (data) {
        _localRepository.saveAuthorization(
          AuthorizationSaveInCacheCommand(token: data.token),
        );
      },
      failure: (error) {},
    );
    return response;
  }

  Future<Result<AuthorizationModel>> registration(
    AuthorizationRegistrationCommand command,
  ) async {
    final response = await _remoteRepository.registration(command);
    response.when(
      success: (data) {
        _localRepository.saveAuthorization(
          AuthorizationSaveInCacheCommand(token: data.token),
        );
      },
      failure: (error) {},
    );
    return response;
  }

  Future<Result<AuthorizationModel?>> getAuthorizationFromLocalStorage() async {
    return _localRepository.getAuthorization();
  }

  Future<Result> logout() async {
    final response = await _remoteRepository.logout();
    _localRepository.clearAuthorization();
    return response;
  }
}
