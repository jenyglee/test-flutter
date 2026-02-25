// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_sales_info_v2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthlySalesInfoV2 _$MonthlySalesInfoV2FromJson(Map<String, dynamic> json) =>
    MonthlySalesInfoV2(
      monthlyTargetSales: (json['monthlyTargetSales'] as num).toInt(),
      nowMonthTargetSales: (json['nowMonthTargetSales'] as num).toInt(),
      totalSales: (json['totalSales'] as num).toInt(),
      averagePurchaseValue: (json['averagePurchaseValue'] as num).toInt(),
      totalHeadker: (json['totalHeadker'] as num).toInt(),
      totalProductSales: (json['totalProductSales'] as num).toInt(),
      productSalesCount: (json['productSalesCount'] as num).toInt(),
      shoppingMallUsageRate: (json['shoppingMallUsageRate'] as num).toDouble(),
      salesTotalAmount: (json['salesTotalAmount'] as num).toInt(),
      incentiveRate: (json['incentiveRate'] as num).toInt(),
      expectedProfit: (json['expectedProfit'] as num).toInt(),
    );

Map<String, dynamic> _$MonthlySalesInfoV2ToJson(MonthlySalesInfoV2 instance) =>
    <String, dynamic>{
      'monthlyTargetSales': instance.monthlyTargetSales,
      'nowMonthTargetSales': instance.nowMonthTargetSales,
      'totalSales': instance.totalSales,
      'averagePurchaseValue': instance.averagePurchaseValue,
      'totalHeadker': instance.totalHeadker,
      'totalProductSales': instance.totalProductSales,
      'productSalesCount': instance.productSalesCount,
      'shoppingMallUsageRate': instance.shoppingMallUsageRate,
      'salesTotalAmount': instance.salesTotalAmount,
      'incentiveRate': instance.incentiveRate,
      'expectedProfit': instance.expectedProfit,
    };
