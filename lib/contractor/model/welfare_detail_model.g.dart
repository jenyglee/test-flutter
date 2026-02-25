// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welfare_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WelfareDetailModel _$WelfareDetailModelFromJson(Map<String, dynamic> json) =>
    WelfareDetailModel(
      title: json['title'] as String,
      contents: json['contents'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
    );

Map<String, dynamic> _$WelfareDetailModelToJson(WelfareDetailModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'contents': instance.contents,
      'thumbnailUrl': instance.thumbnailUrl,
    };
