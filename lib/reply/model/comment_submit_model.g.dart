// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_submit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentSubmitModelImpl _$$CommentSubmitModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CommentSubmitModelImpl(
      replyId: (json['replyId'] as num).toInt(),
      storeName: json['storeName'] as String,
    );

Map<String, dynamic> _$$CommentSubmitModelImplToJson(
        _$CommentSubmitModelImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'storeName': instance.storeName,
    };
