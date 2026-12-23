class SharedPrefsCredentialsSaveRequest {
  final String login;
  final String password;

  new({required this.login, required this.password});

  Map<String, dynamic> get toJson => {'login': login, 'password': password};
}
