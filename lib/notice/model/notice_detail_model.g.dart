// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticeDetailModel _$NoticeDetailModelFromJson(Map<String, dynamic> json) =>
    NoticeDetailModel(
      noticeId: (json['noticeId'] as num?)?.toInt(),
      title: json['title'] as String,
      organization: json['organization'] as String,
      createdDate: json['createdDate'] as String,
      hits: (json['hits'] as num?)?.toInt(),
      contents: json['contents'] as String,
      replyCount: (json['replyCount'] as num?)?.toInt(),
      theme: json['theme'] as String?,
    );

Map<String, dynamic> _$NoticeDetailModelToJson(NoticeDetailModel instance) =>
    <String, dynamic>{
      'noticeId': instance.noticeId,
      'title': instance.title,
      'organization': instance.organization,
      'createdDate': instance.createdDate,
      'hits': instance.hits,
      'contents': instance.contents,
      'theme': instance.theme,
      'replyCount': instance.replyCount,
    };
