import 'package:book_store_client/features/authorization/domain/command/authorization_login_command.dart';
import 'package:book_store_client/features/authorization/domain/command/authorization_registration_command.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:book_store_client/features/authorization/domain/use_case/authorization_use_case.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthorizationBloc extends Bloc<AuthorizationEvent, AuthorizationState> {
  final AuthorizationUseCase _useCase;
  AuthorizationBloc(this._useCase, AuthorizationModel? initAuthorization)
    : super(
        initAuthorization != null
            ? AuthorizationStateLogin(authorization: initAuthorization)
            : AuthorizationStateInitial(),
      ) {
    on<AuthorizationEventLogin>(_onAuthorizationEventLogin);
    on<AuthorizationEventLogout>(_onAuthorizationEventLogout);
    on<AuthorizationEventRegistration>(_onAuthorizationEventRegistration);
    on<AuthorizationEventGetFromLocalStorage>(
      _onAuthorizationEventGetFromLocalStorage,
    );
  }

  Future<void> _onAuthorizationEventLogin(
    AuthorizationEventLogin event,
    Emitter<AuthorizationState> emit,
  ) async {
    emit(AuthorizationStateLoading());
    final response = await _useCase.login(
      AuthorizationLoginCommand(login: event.login, password: event.password),
    );
    response.when(
      success: (data) {
        emit(
          AuthorizationStateLogin(
            authorization: AuthorizationModel(token: data.token),
          ),
        );
      },
      failure: (error) {
        emit(AuthorizationStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onAuthorizationEventLogout(
    AuthorizationEventLogout event,
    Emitter<AuthorizationState> emit,
  ) async {
    emit(AuthorizationStateLoading());
    final response = await _useCase.logout();
    response.when(
      success: (data) {
        emit(AuthorizationStateLogout());
      },
      failure: (error) {
        emit(AuthorizationStateLogout());
      },
    );
  }

  Future<void> _onAuthorizationEventRegistration(
    AuthorizationEventRegistration event,
    Emitter<AuthorizationState> emit,
  ) async {
    emit(AuthorizationStateLoading());
    final response = await _useCase.registration(
      AuthorizationRegistrationCommand(
        firstName: event.firstName,
        lastName: event.lastName,
        secondName: event.secondName,
        email: event.email,
        login: event.login,
        password: event.password,
      ),
    );
    response.when(
      success: (data) {
        emit(
          AuthorizationStateLogin(
            authorization: AuthorizationModel(token: data.token),
          ),
        );
      },
      failure: (error) {
        emit(AuthorizationStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onAuthorizationEventGetFromLocalStorage(
    AuthorizationEventGetFromLocalStorage event,
    Emitter<AuthorizationState> emit,
  ) async {
    final response = await _useCase.getAuthorizationFromLocalStorage();
    response.when(
      success: (data) {
        if (data != null) {
          emit(AuthorizationStateLogin(authorization: data));
        } else {
          emit(AuthorizationStateLogout());
        }
      },
      failure: (error) {
        emit(AuthorizationStateError(message: error.displayMessage));
      },
    );
  }
}
