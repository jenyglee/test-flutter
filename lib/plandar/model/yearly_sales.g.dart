// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'yearly_sales.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlandarYearlySales _$PlandarYearlySalesFromJson(Map<String, dynamic> json) =>
    PlandarYearlySales(
      salesInfos: (json['salesInfos'] as List<dynamic>)
          .map((e) => SalesInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalSales: (json['totalSales'] as num).toInt(),
      averageSales: (json['averageSales'] as num).toInt(),
      averageCustomerTransaction:
          (json['averageCustomerTransaction'] as num).toInt(),
      averageHeadker: (json['averageHeadker'] as num).toInt(),
    );

Map<String, dynamic> _$PlandarYearlySalesToJson(PlandarYearlySales instance) =>
    <String, dynamic>{
      'salesInfos': instance.salesInfos,
      'totalSales': instance.totalSales,
      'averageSales': instance.averageSales,
      'averageCustomerTransaction': instance.averageCustomerTransaction,
      'averageHeadker': instance.averageHeadker,
    };

SalesInfo _$SalesInfoFromJson(Map<String, dynamic> json) => SalesInfo(
      month: (json['month'] as num).toInt(),
      totalSales: (json['totalSales'] as num).toInt(),
      headker: (json['headker'] as num).toInt(),
      customerTransaction: (json['customerTransaction'] as num).toInt(),
    );

Map<String, dynamic> _$SalesInfoToJson(SalesInfo instance) => <String, dynamic>{
      'month': instance.month,
      'totalSales': instance.totalSales,
      'headker': instance.headker,
      'customerTransaction': instance.customerTransaction,
    };
