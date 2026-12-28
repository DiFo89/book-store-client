import 'package:book_store_client/features/credentials/domain/command/credentials_save_command.dart';
import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';
import 'package:book_store_client/features/credentials/domain/use_case/credentials_use_case.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'credentials_event.dart';

class CredentialsBloc extends Bloc<CredentialsEvent, CredentialsState> {
  final CredentialsUseCase _useCase;

  CredentialsBloc(this._useCase) : super(CredentialsStateInitial()) {
    on<CredentialsEventRemove>(_onCredentialsEventRemove);
    on<CredentialsEventFetch>(_onCredentialsEventFetch);
    on<CredentialsEventSet>(_onCredentialsEventSet);
  }

  Future<void> _onCredentialsEventFetch(
    CredentialsEventFetch event,
    Emitter<CredentialsState> emit,
  ) async {
    emit(CredentialsStateLoding());
    final response = await _useCase.getCredentials();

    response.when(
      success: (data) {
        emit(CredentialsStateLoaded(credentials: data));
      },
      failure: (error) {
        emit(CredentialsStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onCredentialsEventSet(
    CredentialsEventSet event,
    Emitter<CredentialsState> emit,
  ) async {
    final response = await _useCase.saveCreditials(
      CredentialsSaveCommand(login: event.login, password: event.password),
    );

    response.when(
      success: (data) {
        emit(
          CredentialsStateLoaded(
            credentials: CredentialsModel(
              login: event.login,
              password: event.password,
            ),
          ),
        );
      },
      failure: (error) {
        emit(CredentialsStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onCredentialsEventRemove(
    CredentialsEventRemove event,
    Emitter<CredentialsState> emit,
  ) async {
    final response = await _useCase.removeCredentials();

    response.when(
      success: (data) {
        emit(CredentialsStateLoaded(credentials: null));
      },
      failure: (error) {
        emit(CredentialsStateError(message: error.displayMessage));
      },
    );
  }
}
