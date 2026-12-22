import 'dart:convert';

import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/model/shared_prefs_local_authorization_model.dart';
import 'package:book_store_client/features/authorization/data/local/shared_prefs/request/shared_prefs_local_authorization_save_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsLocalAuthorizationService {
  final SharedPreferences _preferences;

  new(this._preferences);

  Future<Result> saveAuthorization(
    SharedPrefsLocalAuthorizationSaveRequest request,
  ) async {
    try {
      _preferences.setString('authorization', json.encode(request.tojson));
      return Result.success(null);
    } catch (error) {
      return Result.failure(
        ErrorData(message: error.toString(), statusCode: 500),
      );
    }
  }

  Future<Result<SharedPrefsLocalAuthorizationModel?>> getAuthorization() async {
    try {
      final String? data = _preferences.getString('authorization');
      if (data == null) {
        return Result.success(null);
      }
      return Result.success(
        SharedPrefsLocalAuthorizationModel.fromJson(json.decode(data)),
      );
    } catch (error) {
      return Result.failure(
        ErrorData(message: error.toString(), statusCode: 500),
      );
    }
  }

  Future<Result> clearAuthorization() async {
    try {
      _preferences.remove('authorization');

      return Result.success(null);
    } catch (error) {
      return Result.failure(
        ErrorData(message: error.toString(), statusCode: 500),
      );
    }
  }
}
