// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_cart_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestCartItemModel _$RestCartItemModelFromJson(Map<String, dynamic> json) =>
    RestCartItemModel(
      id: (json['id'] as num).toInt(),
      book: RestBookModel.fromJson(json['book'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num).toInt(),
      cartId: (json['cartId'] as num).toInt(),
    );

Map<String, dynamic> _$RestCartItemModelToJson(RestCartItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'book': instance.book,
      'quantity': instance.quantity,
      'cartId': instance.cartId,
    };
