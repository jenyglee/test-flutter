// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketing_order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketingOrderRequestModelImpl _$$MarketingOrderRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderRequestModelImpl(
      phoneNumber: json['phoneNumber'] as String,
      categoryId: (json['categoryId'] as num).toInt(),
      title: json['title'] as String,
      contents: json['contents'] as String,
    );

Map<String, dynamic> _$$MarketingOrderRequestModelImplToJson(
        _$MarketingOrderRequestModelImpl instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'categoryId': instance.categoryId,
      'title': instance.title,
      'contents': instance.contents,
    };
