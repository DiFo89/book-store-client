// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_prefs_language_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SharedPrefsLanguageModel _$SharedPrefsLanguageModelFromJson(
  Map<String, dynamic> json,
) => SharedPrefsLanguageModel(
  name: json['name'] as String,
  languageCode: json['languageCode'] as String,
  countryCode: json['countryCode'] as String?,
);

Map<String, dynamic> _$SharedPrefsLanguageModelToJson(
  SharedPrefsLanguageModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'languageCode': instance.languageCode,
  'countryCode': instance.countryCode,
};

const _$SharedPrefsLanguageModelJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'name': {'type': 'string'},
    'languageCode': {'type': 'string'},
    'countryCode': {'type': 'string'},
  },
  'required': ['name', 'languageCode', 'countryCode'],
};
