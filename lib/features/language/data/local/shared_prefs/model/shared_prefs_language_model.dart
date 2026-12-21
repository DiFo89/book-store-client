import 'package:json_annotation/json_annotation.dart';

part 'shared_prefs_language_model.g.dart';

@JsonSerializable(createJsonSchema: true)
class SharedPrefsLanguageModel {
  final String name;
  final String languageCode;
  final String? countryCode;

  SharedPrefsLanguageModel({
    required this.name,
    required this.languageCode,
    required this.countryCode,
  });

  factory SharedPrefsLanguageModel.fromJson(Map<String, dynamic> json) =>
      _$SharedPrefsLanguageModelFromJson(json);

  Map<String, dynamic> toJson() => _$SharedPrefsLanguageModelToJson(this);
}
