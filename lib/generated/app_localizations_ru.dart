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

  @override
  String get registrationTitle => 'Регистрация';

  @override
  String get registrationSubtitle =>
      'Заполните данные профиля, чтобы зарегистрироваться';

  @override
  String get repeatPasswordHint => 'Повторите пароль';

  @override
  String get emailHint => 'Email';

  @override
  String get firstNameHint => 'Имя';

  @override
  String get lastNameHint => 'Фамилия';

  @override
  String get secondNameHint => 'Отчество';

  @override
  String get registrationButtonTitle => 'Зарегистрироваться';

  @override
  String get emailValidationError => 'Неверный формат email';

  @override
  String get profileScreenTitle => 'Профиль';

  @override
  String get profileScreenSubtitle => 'Редактирование данных профиля';

  @override
  String get profileEditButton => 'Редактировать';

  @override
  String get emailValiddationLongerError => 'Слишком длинный email';

  @override
  String get exitProfileButtonTitle => 'Выйти';

  @override
  String get ordersScreenTitle => 'Заказы';

  @override
  String get ordersScreenSubtitle => 'Просмотр заказов пользователя';

  @override
  String get orderCardTitle => 'Заказ';

  @override
  String get orderCardDatePrefix => 'от';

  @override
  String get orderStatusNew => 'Новый';

  @override
  String get orderStatusPaid => 'Уплачен';

  @override
  String get orderStatusShipped => 'Отправлен';

  @override
  String get orderStatusDelievered => 'Доставлен';

  @override
  String get orderStatusCanceled => 'Отменен';

  @override
  String get orderSumTitle => 'Сумма';

  @override
  String get orderItemPrice => 'Цена';

  @override
  String get orderItemPeaces => 'шт.';
}
