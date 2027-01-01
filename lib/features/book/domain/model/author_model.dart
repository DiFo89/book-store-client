class AuthorModel {
  final int id;
  final String firstName;
  final String? lastName;
  final String? secondName;

  new({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.secondName,
  });
}
