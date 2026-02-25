// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketing_order_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketingOrderResponseImpl _$$MarketingOrderResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderResponseImpl(
      description: json['description'] as String,
      contents: (json['contents'] as List<dynamic>)
          .map((e) => MarketingOrderInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      first: json['first'] as bool,
      last: json['last'] as bool,
    );

Map<String, dynamic> _$$MarketingOrderResponseImplToJson(
        _$MarketingOrderResponseImpl instance) =>
    <String, dynamic>{
      'description': instance.description,
      'contents': instance.contents,
      'first': instance.first,
      'last': instance.last,
    };

_$MarketingOrderInfoImpl _$$MarketingOrderInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderInfoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      writeDate: json['writeDate'] as String,
      storeName: json['storeName'] as String,
      marketingOrderStatus: json['marketingOrderStatus'] as String,
      isMine: json['isMine'] as bool,
    );

Map<String, dynamic> _$$MarketingOrderInfoImplToJson(
        _$MarketingOrderInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'writeDate': instance.writeDate,
      'storeName': instance.storeName,
      'marketingOrderStatus': instance.marketingOrderStatus,
      'isMine': instance.isMine,
    };
