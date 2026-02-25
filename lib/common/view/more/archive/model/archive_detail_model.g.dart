// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ArchiveDetailModel _$ArchiveDetailModelFromJson(Map<String, dynamic> json) =>
    ArchiveDetailModel(
      title: json['title'] as String,
      organization: json['organization'] as String,
      createdDate: json['createdDate'] as String,
      contents: json['contents'] as String,
      theme: json['theme'] as String?,
    );

Map<String, dynamic> _$ArchiveDetailModelToJson(ArchiveDetailModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'organization': instance.organization,
      'createdDate': instance.createdDate,
      'contents': instance.contents,
      'theme': instance.theme,
    };
