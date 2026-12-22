import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/mapper/rest_authorization_mapper.dart';
import 'package:book_store_client/features/authorization/data/remote/rest/service/rest_authorization_service.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_login_command.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_registration_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';

class RestAuthorizationUtil {
  final RestAuthorizationMapper _mapper;
  final RestAuthorizationService _service;

  new(this._mapper, this._service);

  Future<Result> logout() async {
    return _service.logout();
  }

  Future<Result<AuthorizationModel>> login(
    AuthorizationLoginCommand command,
  ) async {
    final response = await _service.login(
      _mapper.toAuthorizationLoginRequest(command),
    );
    return response.map((el) => _mapper.fromAuthorizationResponse(el));
  }

  Future<Result<AuthorizationModel>> registration(
    AuthorizationRegistrationCommand command,
  ) async {
    final response = await _service.registration(
      _mapper.toAuthrizationRegistrationRequest(command),
    );

    return response.map((el) => _mapper.fromAuthorizationResponse(el));
  }
}
