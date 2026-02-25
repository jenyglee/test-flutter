// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticeListModel _$NoticeListModelFromJson(Map<String, dynamic> json) =>
    NoticeListModel(
      contents: (json['contents'] as List<dynamic>)
          .map((e) => NoticeListItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      first: json['first'] as bool?,
      last: json['last'] as bool?,
    );

Map<String, dynamic> _$NoticeListModelToJson(NoticeListModel instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

NoticeListItemModel _$NoticeListItemModelFromJson(Map<String, dynamic> json) =>
    NoticeListItemModel(
      type: json['type'] as String?,
      noticeId: (json['noticeId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      title: json['title'] as String,
      contents: json['contents'] as String?,
      organization: json['organization'] as String?,
      createdDate: json['createdDate'] as String,
      readOrNot: json['readOrNot'] as bool,
      includesVideo: json['includesVideo'] as bool?,
      likeCount: (json['likeCount'] as num?)?.toInt(),
      replyCount: (json['replyCount'] as num?)?.toInt(),
      approvedReplyYn: json['approvedReplyYn'] as bool?,
      thumbnailExposureYn: json['thumbnailExposureYn'] as bool?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
    );

Map<String, dynamic> _$NoticeListItemModelToJson(
        NoticeListItemModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'noticeId': instance.noticeId,
      'categoryName': instance.categoryName,
      'title': instance.title,
      'contents': instance.contents,
      'organization': instance.organization,
      'createdDate': instance.createdDate,
      'readOrNot': instance.readOrNot,
      'includesVideo': instance.includesVideo,
      'likeCount': instance.likeCount,
      'replyCount': instance.replyCount,
      'thumbnailUrl': instance.thumbnailUrl,
      'approvedReplyYn': instance.approvedReplyYn,
      'thumbnailExposureYn': instance.thumbnailExposureYn,
    };
