import 'package:book_store_client/features/language/domain/model/language_model.dart';

abstract class LanguageEvent {}

class LanguageEventSetLanguage extends LanguageEvent {
  final LanguageModel language;

  LanguageEventSetLanguage({required this.language});
}

class LanguageEventFetchLanguage extends LanguageEvent {
  LanguageEventFetchLanguage();
}
