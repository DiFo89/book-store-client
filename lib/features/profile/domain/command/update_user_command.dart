class UpdateUserCommand {
  final String firstName;
  final String? lastName;
  final String? secondName;
  final String? email;

  new({
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
  });
}
