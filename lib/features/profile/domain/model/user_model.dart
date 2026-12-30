class UserModel {
  final int id;

  final String firstName;

  final String? lastName;

  final String? secondName;

  final String email;

  final String login;

  final String? avatarUrl;

  new({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
    required this.login,
    required this.avatarUrl,
  });
}
