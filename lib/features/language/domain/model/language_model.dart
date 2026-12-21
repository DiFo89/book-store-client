import 'package:material_ui/material_ui.dart';

class LanguageModel {
  final String name;
  final Locale locale;

  LanguageModel({required this.name, required this.locale});

  @override
  bool operator ==(Object other) =>
      other is LanguageModel &&
      other.name == name &&
      other.locale.languageCode == locale.languageCode &&
      other.locale.countryCode == locale.countryCode;

  @override
  int get hashCode => Object.hash(name, locale);
}
