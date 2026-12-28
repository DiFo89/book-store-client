// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestOrderItemModel _$RestOrderItemModelFromJson(Map<String, dynamic> json) =>
    RestOrderItemModel(
      id: (json['id'] as num).toInt(),
      book: RestBookModel.fromJson(json['book'] as Map<String, dynamic>),
      bookTitle: json['bookTitle'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$RestOrderItemModelToJson(RestOrderItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'book': instance.book,
      'bookTitle': instance.bookTitle,
      'price': instance.price,
      'quantity': instance.quantity,
    };
