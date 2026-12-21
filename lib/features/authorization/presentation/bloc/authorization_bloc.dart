import 'package:bloc/bloc.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_state.dart';

class AuthorizationBloc extends Bloc<AuthorizationEvent, AuthorizationState> {
  AuthorizationBloc() : super(AuthorizationStateInitial()) {
    on<AuthorizationEventAuth>(_onAuthorizationEventAuth);
    on<AuthorizationEventLogout>(_onAuthorizationEventLogout);
  }

  Future<void> _onAuthorizationEventAuth(
    AuthorizationEventAuth event,
    Emitter<AuthorizationState> emit,
  ) async {}
  Future<void> _onAuthorizationEventLogout(
    AuthorizationEventLogout event,
    Emitter<AuthorizationState> emit,
  ) async {
    emit(AuthorizationStateLogout());
  }
}
