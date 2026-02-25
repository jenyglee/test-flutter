// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketing_order_edit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketingOrderEditModelImpl _$$MarketingOrderEditModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderEditModelImpl(
      storeName: json['storeName'] as String,
      writer: json['writer'] as String,
      phoneNumber: json['phoneNumber'] as String,
      categoryId: (json['categoryId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      title: json['title'] as String,
      contents: json['contents'] as String,
    );

Map<String, dynamic> _$$MarketingOrderEditModelImplToJson(
        _$MarketingOrderEditModelImpl instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'writer': instance.writer,
      'phoneNumber': instance.phoneNumber,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'title': instance.title,
      'contents': instance.contents,
    };
