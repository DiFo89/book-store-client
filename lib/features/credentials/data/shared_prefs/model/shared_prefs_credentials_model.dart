class SharedPrefsCredentialsModel {
  final String login;
  final String password;

  new({required this.login, required this.password});

  SharedPrefsCredentialsModel.fromJson(Map<String, dynamic> json)
    : login = json['login'],
      password = json['password'];
}
