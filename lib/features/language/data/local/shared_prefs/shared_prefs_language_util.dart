import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/mapper/shared_prefs_language_mapper.dart';
import 'package:book_store_client/features/language/data/local/shared_prefs/service/shared_prefs_language_service.dart';
import 'package:book_store_client/features/language/domain/command/assign_language_command.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';

class SharedPrefsLanguageUtil {
  final SharedPrefsLanguageMapper _mapper;
  final SharedPrefsLanguageService _service;

  new(this._mapper, this._service);

  Future<Result<LanguageModel?>> getCurrentLanguage() async {
    final response = await _service.getCurrentLanguage();
    return response.map((el) => _mapper.fromSharedPrefsModel(el));
  }

  Future<Result> setCurrentLanguage(AssignLanguageCommand command) async {
    final response = await _service.setCurrentLanguage(
      _mapper.toSharedPrefsAssingRequest(command),
    );
    return response;
  }
}
