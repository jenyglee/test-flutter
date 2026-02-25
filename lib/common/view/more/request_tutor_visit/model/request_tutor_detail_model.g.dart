// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_tutor_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestTutorDetailModel _$RequestTutorDetailModelFromJson(
        Map<String, dynamic> json) =>
    RequestTutorDetailModel(
      title: json['title'] as String,
      organization: json['organization'] as String,
      createdDate: json['createdDate'] as String,
      contents: json['contents'] as String,
      theme: json['theme'] as String?,
    );

Map<String, dynamic> _$RequestTutorDetailModelToJson(
        RequestTutorDetailModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'organization': instance.organization,
      'createdDate': instance.createdDate,
      'contents': instance.contents,
      'theme': instance.theme,
    };
