// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      contents: (json['contents'] as List<dynamic>)
          .map((e) => NotificationItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      first: json['first'] as bool?,
      last: json['last'] as bool?,
    );

Map<String, dynamic> _$NotificationModelToJson(NotificationModel instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

NotificationItemModel _$NotificationItemModelFromJson(
        Map<String, dynamic> json) =>
    NotificationItemModel(
      memberPushNotificationId:
          (json['memberPushNotificationId'] as num).toInt(),
      title: json['title'] as String,
      contents: json['contents'] as String,
      sendDate: json['sendDate'] as String,
      isInquiry: json['isInquiry'] as bool,
      type: json['type'] as String,
      noticeId: (json['noticeId'] as num?)?.toInt(),
      detailsId: (json['detailsId'] as num?)?.toInt(),
      categoryName: json['categoryName'] as String?,
    );

Map<String, dynamic> _$NotificationItemModelToJson(
        NotificationItemModel instance) =>
    <String, dynamic>{
      'memberPushNotificationId': instance.memberPushNotificationId,
      'title': instance.title,
      'contents': instance.contents,
      'sendDate': instance.sendDate,
      'isInquiry': instance.isInquiry,
      'type': instance.type,
      'noticeId': instance.noticeId,
      'detailsId': instance.detailsId,
      'categoryName': instance.categoryName,
    };
