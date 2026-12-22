import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/mapper/shared_prefs_local_authorization_mapper.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/service/shared_prefs_local_authorization_service.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_save_in_cache_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';

class SharedPrefsLocalAuthorizationUtil {
  final SharedPrefsLocalAuthorizationService _service;
  final SharedPrefsLocalAuthorizationMapper _mapper;

  new(this._service, this._mapper);

  Future<Result> saveAuthorization(
    AuthorizationSaveInCacheCommand command,
  ) async {
    return _service.saveAuthorization(_mapper.toSaveRequest(command));
  }

  Future<Result<AuthorizationModel?>> getAuthorization() async {
    final response = await _service.getAuthorization();

    return response.map((el) => _mapper.fromAuthorizationResponse(el));
  }

  Future<Result> clearAuthorization() async {
    return _service.clearAuthorization();
  }
}
