class RestAuthorizationLoginRequest {
  final String login;
  final String password;

  new({required this.login, required this.password});

  Map<String, dynamic> get toBody => {'login': login, 'password': password};
}
