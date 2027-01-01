// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestOrderModel _$RestOrderModelFromJson(Map<String, dynamic> json) =>
    RestOrderModel(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      status: json['status'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      items: (json['items'] as List<dynamic>)
          .map((e) => RestOrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$RestOrderModelToJson(RestOrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'status': instance.status,
      'totalAmount': instance.totalAmount,
      'items': instance.items,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
