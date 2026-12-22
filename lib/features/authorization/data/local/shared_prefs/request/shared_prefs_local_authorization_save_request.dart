class SharedPrefsLocalAuthorizationSaveRequest {
  final String token;

  new({required this.token});

  Map<String, dynamic> get tojson => {'token': token};
}
