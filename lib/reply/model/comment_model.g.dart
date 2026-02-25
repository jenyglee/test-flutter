// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentImpl _$$CommentImplFromJson(Map<String, dynamic> json) =>
    _$CommentImpl(
      replyId: (json['replyId'] as num).toInt(),
      writerId: (json['writerId'] as num?)?.toInt(),
      name: json['name'] as String,
      writeDate: json['writeDate'] as String,
      isUpdated: json['isUpdated'] as bool? ?? false,
      contents: json['contents'] as String,
      isSelfReply: json['isSelfReply'] as bool,
      childReplyCount: (json['childReplyCount'] as num?)?.toInt(),
      mentionMemberNickname: json['mentionMemberNickname'] as String?,
      isAccusationCompleted: json['isAccusationCompleted'] as bool?,
    );

Map<String, dynamic> _$$CommentImplToJson(_$CommentImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'writerId': instance.writerId,
      'name': instance.name,
      'writeDate': instance.writeDate,
      'isUpdated': instance.isUpdated,
      'contents': instance.contents,
      'isSelfReply': instance.isSelfReply,
      'childReplyCount': instance.childReplyCount,
      'mentionMemberNickname': instance.mentionMemberNickname,
      'isAccusationCompleted': instance.isAccusationCompleted,
    };
