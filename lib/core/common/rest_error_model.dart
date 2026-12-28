class RestErrorModel {
  final String code;
  final String? message;
  final String? timestamp;
  final String? path;

  new({
    required this.code,
    required this.message,
    required this.timestamp,
    required this.path,
  });

  RestErrorModel.fromJson(Map<String, dynamic> json)
    : code = json['code'],
      message = json['message'],
      timestamp = json['timestamp'],
      path = json['path'];
}
