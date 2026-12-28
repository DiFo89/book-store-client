import 'package:cupertino_ui/cupertino_ui.dart' as cup;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;

import '../../../../generated/app_localizations.dart';
import '../../../features/language/domain/model/language_model.dart';

class ProjectLocales {
  static List<LanguageModel> languages = [
    LanguageModel(name: 'English', locale: const Locale('en', 'US')),
    LanguageModel(name: 'Русский', locale: const Locale('ru', 'RU')),
    LanguageModel(name: '中文', locale: const Locale('zh', 'CN')),
    LanguageModel(name: '中文', locale: const Locale('zh', 'HK')),
  ];

  static LanguageModel defaultLanguage = LanguageModel(
    name: 'Русский',
    locale: const Locale('ru', 'RU'),
  );

  static List<Locale> get supportedLocales =>
      languages.map((e) => e.locale).toList();

  static List<LocalizationsDelegate> localizationDelegates =
      <LocalizationsDelegate>[
        cup.GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        cup.GlobalCupertinoLocalizations.delegate,
        cup.DefaultCupertinoLocalizations.delegate,
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
      ];

  static AppLocalizations of(BuildContext context) =>
      AppLocalizations.of(context);
}
