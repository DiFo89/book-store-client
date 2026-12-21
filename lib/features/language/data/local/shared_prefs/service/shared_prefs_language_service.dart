import 'dart:convert';

import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/model/shared_prefs_language_model.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/request/shared_prefs_assign_language_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsLanguageService {
  final SharedPreferences _sharedPreferences;

  new(this._sharedPreferences);

  Future<Result<SharedPrefsLanguageModel?>> getCurrentLanguage() async {
    try {
      final String? result = _sharedPreferences.getString('currentLanguage');
      if (result == null) {
        return Result.success(null);
      }
      return Result.success(
        SharedPrefsLanguageModel.fromJson(json.decode(result)),
      );
    } catch (error) {
      return Result.failure(
        ErrorData(statusCode: 400, message: error.toString()),
      );
    }
  }

  Future<Result> setCurrentLanguage(
    SharedPrefsAssignLanguageRequest request,
  ) async {
    try {
      String data = json.encode(request.languageModel.toJson());
      _sharedPreferences.setString('currentLanguage', data);
      return Result.success(null);
    } catch (error) {
      return Result.failure(
        ErrorData(statusCode: 400, message: error.toString()),
      );
    }
  }
}
