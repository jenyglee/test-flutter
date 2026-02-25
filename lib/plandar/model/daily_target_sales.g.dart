// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_target_sales.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlandarDailySales _$PlandarDailySalesFromJson(Map<String, dynamic> json) =>
    PlandarDailySales(
      dailySalesRecordType: json['dailySalesRecordType'] as String?,
      otherSales: (json['otherSales'] as num).toInt(),
      cashSales: (json['cashSales'] as num).toInt(),
      alternativeSales: (json['alternativeSales'] as num).toInt(),
      productSales: (json['productSales'] as num).toInt(),
      headker: (json['headker'] as num).toInt(),
    );

Map<String, dynamic> _$PlandarDailySalesToJson(PlandarDailySales instance) =>
    <String, dynamic>{
      'dailySalesRecordType': instance.dailySalesRecordType,
      'otherSales': instance.otherSales,
      'cashSales': instance.cashSales,
      'alternativeSales': instance.alternativeSales,
      'productSales': instance.productSales,
      'headker': instance.headker,
    };
