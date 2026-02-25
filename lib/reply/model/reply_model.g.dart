// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reply_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReplyModel _$ReplyModelFromJson(Map<String, dynamic> json) => ReplyModel(
      contents: (json['contents'] as List<dynamic>)
          .map((e) => ReplyResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..page = (json['page'] as num?)?.toInt()
      ..first = json['first'] as bool?
      ..last = json['last'] as bool?
      ..replyCount = (json['replyCount'] as num?)?.toInt();

Map<String, dynamic> _$ReplyModelToJson(ReplyModel instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
      'replyCount': instance.replyCount,
    };

_$ReplyResponseImpl _$$ReplyResponseImplFromJson(Map<String, dynamic> json) =>
    _$ReplyResponseImpl(
      replyId: (json['replyId'] as num).toInt(),
      name: json['name'] as String,
      writeDate: json['writeDate'] as String,
      isUpdated: json['isUpdated'] as bool,
      contents: json['contents'] as String,
      childReplyCount: (json['childReplyCount'] as num?)?.toInt(),
      isSelfReply: json['isSelfReply'] as bool,
      writerId: (json['writerId'] as num).toInt(),
      isDeleted: json['isDeleted'] as bool?,
      isAccusationCompleted: json['isAccusationCompleted'] as bool,
    );

Map<String, dynamic> _$$ReplyResponseImplToJson(_$ReplyResponseImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'name': instance.name,
      'writeDate': instance.writeDate,
      'isUpdated': instance.isUpdated,
      'contents': instance.contents,
      'childReplyCount': instance.childReplyCount,
      'isSelfReply': instance.isSelfReply,
      'writerId': instance.writerId,
      'isDeleted': instance.isDeleted,
      'isAccusationCompleted': instance.isAccusationCompleted,
    };
