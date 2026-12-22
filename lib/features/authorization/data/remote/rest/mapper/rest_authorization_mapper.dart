import 'package:book_store_client/features/authorization/data/remote/rest/model/rest_authorization_model.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/request/rest_authorization_login_request.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/request/rest_authorization_registration_request.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_login_command.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_registration_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';

class RestAuthorizationMapper {
  RestAuthorizationLoginRequest toAuthorizationLoginRequest(
    AuthorizationLoginCommand command,
  ) {
    return RestAuthorizationLoginRequest(
      login: command.login,
      password: command.password,
    );
  }

  AuthorizationModel fromAuthorizationResponse(RestAuthorizationModel model) {
    return AuthorizationModel(token: model.token);
  }

  RestAuthorizationRegistrationRequest toAuthrizationRegistrationRequest(
    AuthorizationRegistrationCommand command,
  ) {
    return RestAuthorizationRegistrationRequest(
      firstName: command.firstName,
      lastName: command.lastName,
      secondName: command.secondName,
      email: command.email,
      login: command.login,
      password: command.password,
    );
  }
}
