abstract class CredentialsEvent {}

class CredentialsEventFetch extends CredentialsEvent {}

class CredentialsEventSet extends CredentialsEvent {
  final String login;
  final String password;

  new(this.login, this.password);
}

class CredentialsEventRemove extends CredentialsEvent {}
