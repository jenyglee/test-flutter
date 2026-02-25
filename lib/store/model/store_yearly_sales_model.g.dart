// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_yearly_sales_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreYearlySalesModel _$StoreYearlySalesModelFromJson(
        Map<String, dynamic> json) =>
    StoreYearlySalesModel(
      salesInfos: (json['salesInfos'] as List<dynamic>)
          .map((e) => StoreYearlySalesInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoreYearlySalesModelToJson(
        StoreYearlySalesModel instance) =>
    <String, dynamic>{
      'salesInfos': instance.salesInfos,
    };

StoreYearlySalesInfo _$StoreYearlySalesInfoFromJson(
        Map<String, dynamic> json) =>
    StoreYearlySalesInfo(
      month: (json['month'] as num).toInt(),
      totalSales: (json['totalSales'] as num).toInt(),
    );

Map<String, dynamic> _$StoreYearlySalesInfoToJson(
        StoreYearlySalesInfo instance) =>
    <String, dynamic>{
      'month': instance.month,
      'totalSales': instance.totalSales,
    };
