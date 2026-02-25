// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TermsModel _$TermsModelFromJson(Map<String, dynamic> json) => TermsModel(
      termsId: (json['termsId'] as num).toInt(),
      type: json['type'] as String,
      requireYn: json['requireYn'] as bool,
      orders: (json['orders'] as num).toInt(),
      title: json['title'] as String,
      contents: json['contents'] as String,
      isDetail: json['isDetail'] as bool,
    );

Map<String, dynamic> _$TermsModelToJson(TermsModel instance) =>
    <String, dynamic>{
      'termsId': instance.termsId,
      'type': instance.type,
      'requireYn': instance.requireYn,
      'orders': instance.orders,
      'title': instance.title,
      'contents': instance.contents,
      'isDetail': instance.isDetail,
    };
