// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_grade_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreGradeModel _$StoreGradeModelFromJson(Map<String, dynamic> json) =>
    StoreGradeModel(
      storeId: (json['storeId'] as num).toInt(),
      name: json['name'] as String,
      storeName: json['storeName'] as String,
      benefitPercent: (json['benefitPercent'] as num).toDouble(),
      contents: json['contents'] as String,
      shareCount: (json['shareCount'] as num).toInt(),
    );

Map<String, dynamic> _$StoreGradeModelToJson(StoreGradeModel instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'name': instance.name,
      'storeName': instance.storeName,
      'benefitPercent': instance.benefitPercent,
      'contents': instance.contents,
      'shareCount': instance.shareCount,
    };
