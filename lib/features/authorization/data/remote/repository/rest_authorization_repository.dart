import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/rest_authorization_util.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_login_command.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_registration_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:book_store_client/features/authorization/domain/repository/authorization_repository.dart';

class RestAuthorizationRepository implements AuthorizationRepository {
  final RestAuthorizationUtil _util;

  new(this._util);

  @override
  Future<Result<AuthorizationModel>> login(
    AuthorizationLoginCommand command,
  ) async {
    return _util.login(command);
  }

  @override
  Future<Result<dynamic>> logout() async {
    return _util.logout();
  }

  @override
  Future<Result<AuthorizationModel>> registration(
    AuthorizationRegistrationCommand command,
  ) async {
    return _util.registration(command);
  }
}
