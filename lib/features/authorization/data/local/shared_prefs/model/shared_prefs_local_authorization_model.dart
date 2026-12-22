class SharedPrefsLocalAuthorizationModel {
  final String token;

  new({required this.token});

  SharedPrefsLocalAuthorizationModel.fromJson(Map<String, dynamic> json)
    : token = json['token'];
}
