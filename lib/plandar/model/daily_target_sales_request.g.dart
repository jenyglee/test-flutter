// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_target_sales_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyTargetSales _$DailyTargetSalesFromJson(Map<String, dynamic> json) =>
    DailyTargetSales(
      dailySalesRecordType: json['dailySalesRecordType'] as String?,
      otherSales: (json['otherSales'] as num).toInt(),
      cashSales: (json['cashSales'] as num).toInt(),
      alternativeSales: (json['alternativeSales'] as num).toInt(),
      productSales: (json['productSales'] as num).toInt(),
      headker: (json['headker'] as num).toInt(),
    );

Map<String, dynamic> _$DailyTargetSalesToJson(DailyTargetSales instance) =>
    <String, dynamic>{
      'dailySalesRecordType': instance.dailySalesRecordType,
      'otherSales': instance.otherSales,
      'cashSales': instance.cashSales,
      'alternativeSales': instance.alternativeSales,
      'productSales': instance.productSales,
      'headker': instance.headker,
    };
