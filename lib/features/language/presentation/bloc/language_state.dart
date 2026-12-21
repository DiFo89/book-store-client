import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:equatable/equatable.dart';

abstract class LanguageState extends Equatable {}

class LanguageStateInitial extends LanguageState {
  @override
  List<Object?> get props => [];
}

class LanguageStateLoading extends LanguageState {
  @override
  List<Object?> get props => [];
}

class LanguageStateError extends LanguageState {
  final String message;

  LanguageStateError({required this.message});

  @override
  List<Object?> get props => [];
}

class LanguageStateLoaded extends LanguageState {
  final LanguageModel? languageModel;

  new(this.languageModel);

  @override
  List<Object?> get props => [];
}
