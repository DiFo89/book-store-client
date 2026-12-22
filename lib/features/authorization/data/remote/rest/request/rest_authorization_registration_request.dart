class RestAuthorizationRegistrationRequest {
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

  Map<String, dynamic> get toBody => {
    'firstName': firstName,
    'lastName': lastName,
    'secondName': secondName,
    'email': email,
    'login': login,
    'password': password,
  };
}
