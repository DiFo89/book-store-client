abstract class AuthorizationEvent {}

class AuthorizationEventAuth extends AuthorizationEvent {
  final String authToken;

  AuthorizationEventAuth({required this.authToken});
}

class AuthorizationEventLogout extends AuthorizationEvent {}
