// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_quickscroll_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreQuickscrollModel _$StoreQuickscrollModelFromJson(
        Map<String, dynamic> json) =>
    StoreQuickscrollModel(
      storeId: (json['storeId'] as num).toInt(),
      name: json['name'] as String,
      storeName: json['storeName'] as String,
      benefitPercent: (json['benefitPercent'] as num).toDouble(),
      contents: json['contents'] as String,
      totalPrice: (json['totalPrice'] as num).toInt(),
      customerTransaction: (json['customerTransaction'] as num).toInt(),
      procedurePrice: (json['procedurePrice'] as num).toInt(),
      productPrice: (json['productPrice'] as num).toInt(),
      visitCount: (json['visitCount'] as num).toInt(),
      shareCount: (json['shareCount'] as num).toInt(),
      zimusaPrice: (json['zimusaPrice'] as num?)?.toInt(),
      zimusaRate: (json['zimusaRate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$StoreQuickscrollModelToJson(
        StoreQuickscrollModel instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'name': instance.name,
      'storeName': instance.storeName,
      'benefitPercent': instance.benefitPercent,
      'contents': instance.contents,
      'totalPrice': instance.totalPrice,
      'customerTransaction': instance.customerTransaction,
      'procedurePrice': instance.procedurePrice,
      'productPrice': instance.productPrice,
      'visitCount': instance.visitCount,
      'shareCount': instance.shareCount,
      'zimusaPrice': instance.zimusaPrice,
      'zimusaRate': instance.zimusaRate,
    };
