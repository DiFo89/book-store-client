abstract class AuthorizationEvent {}

class AuthorizationEventLogin extends AuthorizationEvent {
  final String login;
  final String password;

  AuthorizationEventLogin({required this.login, required this.password});
}

class AuthorizationEventLogout extends AuthorizationEvent {}

class AuthorizationEventRegistration extends AuthorizationEvent {
  final String firstName;
  final String? lastName;
  final String? secondName;
  final String email;
  final String login;
  final String password;

  new({
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
    required this.login,
    required this.password,
  });
}

class AuthorizationEventGetFromLocalStorage extends AuthorizationEvent {}
