// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get loginTitle => 'Вход';

  @override
  String get loginSubtitle => 'Введите логин и пароль, чтобы войти.';

  @override
  String get loginButton => 'Войти';

  @override
  String get passwordHint => 'Пароль';

  @override
  String get loginHint => 'Логин';

  @override
  String get registrationLink => 'зарегистрируйтесь';

  @override
  String get registrationText => 'Если у вас нет аккаунта, то ';

  @override
  String get loginRememberAuth => 'Запомнить';
}
