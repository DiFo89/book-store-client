import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/mapper/shared_prefs_credentials_mapper.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/service/shared_prefs_credentials_service.dart';
import 'package:book_store_client/features/credentials/domain/command/credentials_save_command.dart';
import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';

class SharedPrefsCredentialsUtil {
  final SharedPrefsCredentialsService _service;
  final SharedPrefsCredentialsMapper _mapper;

  new(this._service, this._mapper);

  Future<Result> saveCredentials(CredentialsSaveCommand command) async {
    return _service.saveCredentials(_mapper.toSharedPrefsSaveRequest(command));
  }

  Future<Result> removeCredentials() async {
    return _service.removeCredentials();
  }

  Future<Result<CredentialsModel?>> getCredentials() async {
    final response = await _service.getCredentials();
    return response.map((el) => _mapper.fromCredentialsResponse(el));
  }
}
