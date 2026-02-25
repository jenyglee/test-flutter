// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticeCategoryModel _$NoticeCategoryModelFromJson(Map<String, dynamic> json) =>
    NoticeCategoryModel(
      categoryId: (json['categoryId'] as num).toInt(),
      name: json['name'] as String,
      exposureOrder: (json['exposureOrder'] as num).toInt(),
    );

Map<String, dynamic> _$NoticeCategoryModelToJson(
        NoticeCategoryModel instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'name': instance.name,
      'exposureOrder': instance.exposureOrder,
    };
