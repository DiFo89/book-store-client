import '../../../../core/common/response_model.dart';
import '../command/authorization_login_command.dart';
import '../command/authorization_registration_command.dart';
import '../model/authorization_model.dart';

abstract class AuthorizationRepository {
  Future<Result<AuthorizationModel>> login(AuthorizationLoginCommand command);
  Future<Result<AuthorizationModel>> registration(
    AuthorizationRegistrationCommand command,
  );
  Future<Result> logout();
}
