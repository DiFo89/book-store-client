// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestCartModel _$RestCartModelFromJson(Map<String, dynamic> json) =>
    RestCartModel(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      totalItems: (json['totalItems'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      items: (json['items'] as List<dynamic>)
          .map((e) => RestCartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RestCartModelToJson(RestCartModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'totalItems': instance.totalItems,
      'totalAmount': instance.totalAmount,
      'items': instance.items,
    };
