// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_tab_bar_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopTabBarModel _$TopTabBarModelFromJson(Map<String, dynamic> json) =>
    TopTabBarModel(
      categoryId: (json['categoryId'] as num).toInt(),
      name: json['name'] as String,
      exposureOrder: (json['exposureOrder'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TopTabBarModelToJson(TopTabBarModel instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'name': instance.name,
      'exposureOrder': instance.exposureOrder,
    };
