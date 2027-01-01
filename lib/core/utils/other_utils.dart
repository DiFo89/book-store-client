import 'dart:math';

import 'package:book_store_client/core/config/constants/project_locales.dart';
import 'package:get_it/get_it.dart';

import '../../features/authorization/domain/model/authorization_model.dart';
import '../../features/authorization/domain/use_case/authorization_use_case.dart';
import '../../features/language/domain/model/language_model.dart';
import '../../features/language/domain/use_case/language_use_case.dart';
import '../common/response_model.dart';

class OtherUtils {
  static Future<AuthorizationModel?> getAuthorizationFromCache() async {
    final Result<AuthorizationModel?> authorizationResult =
        await GetIt.I<AuthorizationUseCase>()
            .getAuthorizationFromLocalStorage();
    AuthorizationModel? authorization;
    authorizationResult.when(
      success: (data) {
        authorization = data;
      },
      failure: (error) {},
    );
    return authorization;
  }

  static Future<LanguageModel> getLanguageFromCache() async {
    final Result<LanguageModel> languageResult =
        await GetIt.I<LanguageUseCase>().getCurrentLanguage();
    LanguageModel? languageModel;
    languageResult.when(
      success: (data) {
        languageModel = data;
      },
      failure: (error) {},
    );
    return languageModel ?? ProjectLocales.defaultLanguage;
  }

  static String doubleToPrice(double price) {
    return price.toStringAsFixed(2);
  }

  static List<T> insertItems<T>(Iterable<T> list, T item) {
    List<T> result = List.from(list);
    for (int i = 1; i < list.length * 2 - 1; i += 2) {
      result.insert(i, item);
    }
    return result;
  }

  static double degreesToRadians(double angle) {
    return angle * pi / 180;
  }
}
