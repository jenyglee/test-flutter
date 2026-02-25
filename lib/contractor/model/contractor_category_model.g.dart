// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contractor_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractorCategoryModel _$ContractorCategoryModelFromJson(
        Map<String, dynamic> json) =>
    ContractorCategoryModel(
      categoryId: (json['categoryId'] as num).toInt(),
      name: json['name'] as String,
      salonExposureType: json['salonExposureType'] as String,
    );

Map<String, dynamic> _$ContractorCategoryModelToJson(
        ContractorCategoryModel instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'name': instance.name,
      'salonExposureType': instance.salonExposureType,
    };
