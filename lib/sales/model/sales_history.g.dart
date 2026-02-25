// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

YearlySalesInfo _$YearlySalesInfoFromJson(Map<String, dynamic> json) =>
    YearlySalesInfo(
      historySalesInfos: (json['historySalesInfos'] as List<dynamic>)
          .map((e) => MonthlyHistoryInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$YearlySalesInfoToJson(YearlySalesInfo instance) =>
    <String, dynamic>{
      'historySalesInfos': instance.historySalesInfos,
    };

MonthlyHistoryInfo _$MonthlyHistoryInfoFromJson(Map<String, dynamic> json) =>
    MonthlyHistoryInfo(
      month: (json['month'] as num).toInt(),
      totalSales: (json['totalSales'] as num).toInt(),
      totalProductSales: (json['totalProductSales'] as num).toInt(),
      totalHeadker: (json['totalHeadker'] as num).toInt(),
    );

Map<String, dynamic> _$MonthlyHistoryInfoToJson(MonthlyHistoryInfo instance) =>
    <String, dynamic>{
      'month': instance.month,
      'totalSales': instance.totalSales,
      'totalProductSales': instance.totalProductSales,
      'totalHeadker': instance.totalHeadker,
    };
