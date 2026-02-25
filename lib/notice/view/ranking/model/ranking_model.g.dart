// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankingModelImpl _$$RankingModelImplFromJson(Map<String, dynamic> json) =>
    _$RankingModelImpl(
      order: json['order'] as String,
      gapOrder: (json['gapOrder'] as num?)?.toInt(),
      brandName: json['brandName'] as String,
      storeName: json['storeName'] as String,
      nickname: json['nickname'] as String,
      percent: json['percent'] as String,
      amount: json['amount'] as String,
      city: json['city'] as String?,
      isDeadline: json['isDeadline'] as bool?,
    );

Map<String, dynamic> _$$RankingModelImplToJson(_$RankingModelImpl instance) =>
    <String, dynamic>{
      'order': instance.order,
      'gapOrder': instance.gapOrder,
      'brandName': instance.brandName,
      'storeName': instance.storeName,
      'nickname': instance.nickname,
      'percent': instance.percent,
      'amount': instance.amount,
      'city': instance.city,
      'isDeadline': instance.isDeadline,
    };
