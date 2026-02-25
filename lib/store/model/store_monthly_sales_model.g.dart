// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_monthly_sales_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreMonthlySalesModel _$StoreMonthlySalesModelFromJson(
        Map<String, dynamic> json) =>
    StoreMonthlySalesModel(
      totalPrice: (json['totalPrice'] as num).toInt(),
      customerTransaction: (json['customerTransaction'] as num).toInt(),
      procedurePrice: (json['procedurePrice'] as num).toInt(),
      productPrice: (json['productPrice'] as num).toInt(),
      visitCount: (json['visitCount'] as num).toInt(),
      zimusaPrice: (json['zimusaPrice'] as num?)?.toInt(),
      zimusaRate: (json['zimusaRate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$StoreMonthlySalesModelToJson(
        StoreMonthlySalesModel instance) =>
    <String, dynamic>{
      'totalPrice': instance.totalPrice,
      'customerTransaction': instance.customerTransaction,
      'procedurePrice': instance.procedurePrice,
      'productPrice': instance.productPrice,
      'visitCount': instance.visitCount,
      'zimusaPrice': instance.zimusaPrice,
      'zimusaRate': instance.zimusaRate,
    };
