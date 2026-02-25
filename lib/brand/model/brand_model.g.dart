// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) => BrandModel(
      contents: (json['contents'] as List<dynamic>)
          .map((e) => e == null
              ? null
              : BrandInfoDetailResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      first: json['first'] as bool?,
      last: json['last'] as bool?,
    );

Map<String, dynamic> _$BrandModelToJson(BrandModel instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

BrandInfoDetailResponse _$BrandInfoDetailResponseFromJson(
        Map<String, dynamic> json) =>
    BrandInfoDetailResponse(
      brandInfoId: (json['brandInfoId'] as num).toInt(),
      representationImage: json['representationImage'] as String,
      logoImage: json['logoImage'] as String,
      contents: json['contents'] as String? ?? "",
      representationColor: json['representationColor'] as String,
    );

Map<String, dynamic> _$BrandInfoDetailResponseToJson(
        BrandInfoDetailResponse instance) =>
    <String, dynamic>{
      'brandInfoId': instance.brandInfoId,
      'representationImage': instance.representationImage,
      'logoImage': instance.logoImage,
      'contents': instance.contents,
      'representationColor': instance.representationColor,
    };
