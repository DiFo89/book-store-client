import 'dart:convert';

import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/model/shared_prefs_credentials_model.dart';
import 'package:book_store_client/features/credentials/data/shared_prefs/request/shared_prefs_credentials_save_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsCredentialsService {
  final SharedPreferences _sharedPreferences;

  new(this._sharedPreferences);

  Future<Result> saveCredentials(
    SharedPrefsCredentialsSaveRequest request,
  ) async {
    try {
      _sharedPreferences.setString('credentials', json.encode(request.toJson));
      return Result.success(null);
    } catch (error) {
      return Result.failure(
        ErrorData(statusCode: 400, message: error.toString()),
      );
    }
  }

  Future<Result> removeCredentials() async {
    try {
      _sharedPreferences.remove('credentials');
      return Result.success(null);
    } catch (error) {
      return Result.failure(
        ErrorData(statusCode: 400, message: error.toString()),
      );
    }
  }

  Future<Result<SharedPrefsCredentialsModel?>> getCredentials() async {
    try {
      final String? result = _sharedPreferences.getString('credentials');
      if (result == null) {
        return Result.success(null);
      }
      return Result.success(
        SharedPrefsCredentialsModel.fromJson(json.decode(result)),
      );
    } catch (error) {
      return Result.failure(
        ErrorData(statusCode: 400, message: error.toString()),
      );
    }
  }
}
