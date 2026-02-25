// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BrandListModelImpl _$$BrandListModelImplFromJson(Map<String, dynamic> json) =>
    _$BrandListModelImpl(
      type: json['type'] as String,
      brandInfoId: (json['brandInfoId'] as num).toInt(),
      iconImage: json['iconImage'] as String?,
      iconTitle: json['iconTitle'] as String?,
      url: json['url'] as String?,
      logoImage: json['logoImage'] as String?,
      logoTitle: json['logoTitle'] as String?,
    );

Map<String, dynamic> _$$BrandListModelImplToJson(
        _$BrandListModelImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'brandInfoId': instance.brandInfoId,
      'iconImage': instance.iconImage,
      'iconTitle': instance.iconTitle,
      'url': instance.url,
      'logoImage': instance.logoImage,
      'logoTitle': instance.logoTitle,
    };
