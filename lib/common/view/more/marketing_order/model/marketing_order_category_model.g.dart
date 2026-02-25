// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketing_order_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketingOrderCategoryModelImpl _$$MarketingOrderCategoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderCategoryModelImpl(
      categoryId: (json['categoryId'] as num).toInt(),
      name: json['name'] as String,
      titleHint: json['titleHint'] as String,
      contentsHint: json['contentsHint'] as String,
    );

Map<String, dynamic> _$$MarketingOrderCategoryModelImplToJson(
        _$MarketingOrderCategoryModelImpl instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'name': instance.name,
      'titleHint': instance.titleHint,
      'contentsHint': instance.contentsHint,
    };
