// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_country_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankingCountryModelImpl _$$RankingCountryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RankingCountryModelImpl(
      order: json['order'] as String,
      branName: json['branName'] as String,
      storeName: json['storeName'] as String,
      nickname: json['nickname'] as String,
      percent: json['percent'] as String,
      amount: json['amount'] as String,
      city: json['city'] as String,
    );

Map<String, dynamic> _$$RankingCountryModelImplToJson(
        _$RankingCountryModelImpl instance) =>
    <String, dynamic>{
      'order': instance.order,
      'branName': instance.branName,
      'storeName': instance.storeName,
      'nickname': instance.nickname,
      'percent': instance.percent,
      'amount': instance.amount,
      'city': instance.city,
    };
