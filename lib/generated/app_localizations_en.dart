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
}
