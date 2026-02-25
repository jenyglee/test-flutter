// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plandar_monthly_sales.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlandarMonthlySales _$PlandarMonthlySalesFromJson(Map<String, dynamic> json) =>
    PlandarMonthlySales(
      totalSales: (json['totalSales'] as num).toInt(),
      totalProductSales: (json['totalProductSales'] as num).toInt(),
      totalHeadker: (json['totalHeadker'] as num).toInt(),
      targetSales: (json['targetSales'] as num).toInt(),
      targetProductSales: (json['targetProductSales'] as num).toInt(),
      targetHeadker: (json['targetHeadker'] as num).toInt(),
      salesProfit: (json['salesProfit'] as num).toInt(),
      salesProfitRatio: (json['salesProfitRatio'] as num).toInt(),
      productProfit: (json['productProfit'] as num).toInt(),
      productProfitRatio: (json['productProfitRatio'] as num).toInt(),
      headkerProfit: (json['headkerProfit'] as num).toInt(),
      headkerProfitRatio: (json['headkerProfitRatio'] as num).toInt(),
      salesTotalAmount: (json['salesTotalAmount'] as num).toInt(),
      averagePurchaseValue: (json['averagePurchaseValue'] as num).toInt(),
      originalTargetSales: (json['originalTargetSales'] as num?)?.toInt(),
      originalTargetProductSales:
          (json['originalTargetProductSales'] as num?)?.toInt(),
      originalTargetHeadker: (json['originalTargetHeadker'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PlandarMonthlySalesToJson(
        PlandarMonthlySales instance) =>
    <String, dynamic>{
      'totalSales': instance.totalSales,
      'totalProductSales': instance.totalProductSales,
      'totalHeadker': instance.totalHeadker,
      'targetSales': instance.targetSales,
      'targetProductSales': instance.targetProductSales,
      'targetHeadker': instance.targetHeadker,
      'salesProfit': instance.salesProfit,
      'salesProfitRatio': instance.salesProfitRatio,
      'productProfit': instance.productProfit,
      'productProfitRatio': instance.productProfitRatio,
      'headkerProfit': instance.headkerProfit,
      'headkerProfitRatio': instance.headkerProfitRatio,
      'salesTotalAmount': instance.salesTotalAmount,
      'averagePurchaseValue': instance.averagePurchaseValue,
      'originalTargetSales': instance.originalTargetSales,
      'originalTargetProductSales': instance.originalTargetProductSales,
      'originalTargetHeadker': instance.originalTargetHeadker,
    };
