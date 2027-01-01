// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Log in';

  @override
  String get loginSubtitle => 'Enter your login and password to log in.';

  @override
  String get loginButton => 'Log in';

  @override
  String get passwordHint => 'Password';

  @override
  String get loginHint => 'Login';

  @override
  String get registrationLink => 'register account';

  @override
  String get registrationText => 'If there is no account, then ';

  @override
  String get loginRememberAuth => 'Remember';

  @override
  String get registrationTitle => 'Registration';

  @override
  String get registrationSubtitle => 'Enter your profile details to register.';

  @override
  String get repeatPasswordHint => 'Repeat password';

  @override
  String get emailHint => 'Email';

  @override
  String get firstNameHint => 'First name';

  @override
  String get lastNameHint => 'Last name';

  @override
  String get secondNameHint => 'Second name';

  @override
  String get registrationButtonTitle => 'Register';

  @override
  String get emailValidationError => 'Wrong email format';

  @override
  String get profileScreenTitle => 'Profile';

  @override
  String get profileScreenSubtitle => 'Editing profile data';

  @override
  String get profileEditButton => 'Edit';

  @override
  String get emailValiddationLongerError => 'Email is too long';

  @override
  String get exitProfileButtonTitle => 'Log out';

  @override
  String get ordersScreenTitle => 'Orders';

  @override
  String get ordersScreenSubtitle => 'Viewing user orders';

  @override
  String get orderCardTitle => 'Order';

  @override
  String get orderCardDatePrefix => 'since';

  @override
  String get orderStatusNew => 'New';

  @override
  String get orderStatusPaid => 'Paid';

  @override
  String get orderStatusShipped => 'Shipped';

  @override
  String get orderStatusDelievered => 'Delievered';

  @override
  String get orderStatusCanceled => 'Canceled';

  @override
  String get orderSumTitle => 'Sum';

  @override
  String get orderItemPrice => 'Price';

  @override
  String get orderItemPeaces => 'pcs.';
}
