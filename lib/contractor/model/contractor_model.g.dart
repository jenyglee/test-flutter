// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contractor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractorModel _$ContractorModelFromJson(Map<String, dynamic> json) =>
    ContractorModel(
      salonInfos: (json['salonInfos'] as List<dynamic>)
          .map((e) => e == null
              ? null
              : ContractorResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      first: json['first'] as bool?,
      last: json['last'] as bool?,
    );

Map<String, dynamic> _$ContractorModelToJson(ContractorModel instance) =>
    <String, dynamic>{
      'salonInfos': instance.salonInfos,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

ContractorResponse _$ContractorResponseFromJson(Map<String, dynamic> json) =>
    ContractorResponse(
      salonId: (json['salonId'] as num).toInt(),
      contents: json['contents'] as String?,
      representationImage: json['representationImage'] as String?,
      title: json['title'] as String,
      logoImage: json['logoImage'] as String?,
      representationColor: json['representationColor'] as String?,
      linkUrl: json['linkUrl'] as String?,
    );

Map<String, dynamic> _$ContractorResponseToJson(ContractorResponse instance) =>
    <String, dynamic>{
      'salonId': instance.salonId,
      'title': instance.title,
      'contents': instance.contents,
      'representationImage': instance.representationImage,
      'logoImage': instance.logoImage,
      'representationColor': instance.representationColor,
      'linkUrl': instance.linkUrl,
    };
