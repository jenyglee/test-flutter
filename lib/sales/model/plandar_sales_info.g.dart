// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plandar_sales_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlandarSalesInfo _$PlandarSalesInfoFromJson(Map<String, dynamic> json) =>
    PlandarSalesInfo(
      localDate: json['localDate'] as String?,
      sales: (json['sales'] as num).toInt(),
      dailySalesRecordType: json['dailySalesRecordType'] as String,
    );

Map<String, dynamic> _$PlandarSalesInfoToJson(PlandarSalesInfo instance) =>
    <String, dynamic>{
      'localDate': instance.localDate,
      'sales': instance.sales,
      'dailySalesRecordType': instance.dailySalesRecordType,
    };

MonthlySalesInfo _$MonthlySalesInfoFromJson(Map<String, dynamic> json) =>
    MonthlySalesInfo(
      totalSales: (json['totalSales'] as num).toInt(),
      dailySalesInfos: (json['dailySalesInfos'] as List<dynamic>)
          .map((e) => PlandarSalesInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalProductSales: (json['totalProductSales'] as num).toInt(),
      totalHeadker: (json['totalHeadker'] as num).toInt(),
      targetSales: (json['targetSales'] as num).toInt(),
      targetProductSales: (json['targetProductSales'] as num).toInt(),
      targetHeadker: (json['targetHeadker'] as num).toInt(),
      productProfit: (json['productProfit'] as num).toInt(),
      productProfitRatio: (json['productProfitRatio'] as num).toInt(),
      salesProfitRatio: (json['salesProfitRatio'] as num).toInt(),
      salesProfit: (json['salesProfit'] as num).toInt(),
      headkerProfit: (json['headkerProfit'] as num).toInt(),
      headkerProfitRatio: (json['headkerProfitRatio'] as num).toInt(),
      salesTotalAmount: (json['salesTotalAmount'] as num).toInt(),
      averagePurchaseValue: (json['averagePurchaseValue'] as num).toInt(),
    );

Map<String, dynamic> _$MonthlySalesInfoToJson(MonthlySalesInfo instance) =>
    <String, dynamic>{
      'totalSales': instance.totalSales,
      'dailySalesInfos': instance.dailySalesInfos,
      'totalProductSales': instance.totalProductSales,
      'totalHeadker': instance.totalHeadker,
      'targetSales': instance.targetSales,
      'targetProductSales': instance.targetProductSales,
      'targetHeadker': instance.targetHeadker,
      'productProfit': instance.productProfit,
      'productProfitRatio': instance.productProfitRatio,
      'salesProfitRatio': instance.salesProfitRatio,
      'salesProfit': instance.salesProfit,
      'headkerProfit': instance.headkerProfit,
      'headkerProfitRatio': instance.headkerProfitRatio,
      'salesTotalAmount': instance.salesTotalAmount,
      'averagePurchaseValue': instance.averagePurchaseValue,
    };
