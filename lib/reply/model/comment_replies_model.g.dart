// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_replies_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentRepliesModelImpl _$$CommentRepliesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CommentRepliesModelImpl(
      code: json['code'] as String,
      message: json['message'] as String,
      data: RepliesData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CommentRepliesModelImplToJson(
        _$CommentRepliesModelImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_$RepliesDataImpl _$$RepliesDataImplFromJson(Map<String, dynamic> json) =>
    _$RepliesDataImpl(
      page: (json['page'] as num).toInt(),
      first: json['first'] as bool,
      last: json['last'] as bool,
      replyCount: (json['replyCount'] as num).toInt(),
      contents: (json['contents'] as List<dynamic>)
          .map((e) => CommentReplies.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RepliesDataImplToJson(_$RepliesDataImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
      'replyCount': instance.replyCount,
      'contents': instance.contents,
    };

_$CommentRepliesImpl _$$CommentRepliesImplFromJson(Map<String, dynamic> json) =>
    _$CommentRepliesImpl(
      replyId: (json['replyId'] as num).toInt(),
      writerId: (json['writerId'] as num).toInt(),
      name: json['name'] as String,
      writeDate: json['writeDate'] as String,
      isUpdated: json['isUpdated'] as bool,
      contents: json['contents'] as String,
      childReplyCount: (json['childReplyCount'] as num).toInt(),
      isSelfReply: json['isSelfReply'] as bool,
      childReplyInfoResponses: (json['childReplyInfoResponses']
              as List<dynamic>)
          .map(
              (e) => ChildReplyInfoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CommentRepliesImplToJson(
        _$CommentRepliesImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'writerId': instance.writerId,
      'name': instance.name,
      'writeDate': instance.writeDate,
      'isUpdated': instance.isUpdated,
      'contents': instance.contents,
      'childReplyCount': instance.childReplyCount,
      'isSelfReply': instance.isSelfReply,
      'childReplyInfoResponses': instance.childReplyInfoResponses,
    };

_$ChildReplyInfoResponseImpl _$$ChildReplyInfoResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ChildReplyInfoResponseImpl(
      replyId: (json['replyId'] as num).toInt(),
      name: json['name'] as String,
      writeDate: json['writeDate'] as String,
      writerId: (json['writerId'] as num).toInt(),
      isUpdated: json['isUpdated'] as bool,
      contents: json['contents'] as String,
      isSelfReply: json['isSelfReply'] as bool,
      mentionMemberNickname: json['mentionMemberNickname'] as String,
      isAccusationCompleted: json['isAccusationCompleted'] as bool,
    );

Map<String, dynamic> _$$ChildReplyInfoResponseImplToJson(
        _$ChildReplyInfoResponseImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'name': instance.name,
      'writeDate': instance.writeDate,
      'writerId': instance.writerId,
      'isUpdated': instance.isUpdated,
      'contents': instance.contents,
      'isSelfReply': instance.isSelfReply,
      'mentionMemberNickname': instance.mentionMemberNickname,
      'isAccusationCompleted': instance.isAccusationCompleted,
    };
