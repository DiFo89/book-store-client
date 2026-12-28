import 'package:book_store_client/features/language/domain/command/assign_language_command.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:book_store_client/features/language/domain/use_case/language_use_case.dart';
import 'package:book_store_client/features/language/presentation/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'language_event.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  final LanguageUseCase _useCase;

  LanguageBloc(this._useCase, LanguageModel? initLanguage)
    : super(LanguageStateLoaded(initLanguage)) {
    on<LanguageEventSetLanguage>(_onLanguageEventSetLanguage);
    on<LanguageEventFetchLanguage>(_onLanguageEventFetchLanguage);
  }

  Future<void> _onLanguageEventSetLanguage(
    LanguageEventSetLanguage event,
    Emitter<LanguageState> emit,
  ) async {
    final response = await _useCase.setCurrentLanguage(
      AssignLanguageCommand(languageModel: event.language),
    );
    response.when(
      success: (data) {
        emit(LanguageStateLoaded(event.language));
      },
      failure: (error) {
        emit(LanguageStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onLanguageEventFetchLanguage(
    LanguageEventFetchLanguage event,
    Emitter<LanguageState> emit,
  ) async {
    final response = await _useCase.getCurrentLanguage();
    response.when(
      success: (data) {
        emit(LanguageStateLoaded(data));
      },
      failure: (error) {
        emit(LanguageStateError(message: error.displayMessage));
      },
    );
  }
}
