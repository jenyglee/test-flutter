// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_sales_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreSalesModel _$StoreSalesModelFromJson(Map<String, dynamic> json) =>
    StoreSalesModel(
      nowPrice: (json['nowPrice'] as num).toInt(),
      beforePrice: (json['beforePrice'] as num).toInt(),
      priceRate: (json['priceRate'] as num).toInt(),
      customerTransaction: (json['customerTransaction'] as num).toInt(),
      customerTransactionRate: (json['customerTransactionRate'] as num).toInt(),
    );

Map<String, dynamic> _$StoreSalesModelToJson(StoreSalesModel instance) =>
    <String, dynamic>{
      'nowPrice': instance.nowPrice,
      'beforePrice': instance.beforePrice,
      'priceRate': instance.priceRate,
      'customerTransaction': instance.customerTransaction,
      'customerTransactionRate': instance.customerTransactionRate,
    };
