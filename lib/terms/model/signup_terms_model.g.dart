// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_terms_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpTermsModel _$SignUpTermsModelFromJson(Map<String, dynamic> json) =>
    SignUpTermsModel(
      termsId: (json['termsId'] as num).toInt(),
      type: json['type'] as String,
      requireYn: json['requireYn'] as bool,
      orders: (json['orders'] as num).toInt(),
      title: json['title'] as String,
      contents: json['contents'] as String,
      isDetail: json['isDetail'] as bool,
    );

Map<String, dynamic> _$SignUpTermsModelToJson(SignUpTermsModel instance) =>
    <String, dynamic>{
      'termsId': instance.termsId,
      'type': instance.type,
      'requireYn': instance.requireYn,
      'orders': instance.orders,
      'title': instance.title,
      'contents': instance.contents,
      'isDetail': instance.isDetail,
    };
