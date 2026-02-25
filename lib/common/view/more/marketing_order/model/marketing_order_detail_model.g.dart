// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketing_order_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MarketingOrderDetailModelImpl _$$MarketingOrderDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderDetailModelImpl(
      title: json['title'] as String,
      writeDate: json['writeDate'] as String,
      storeName: json['storeName'] as String,
      contents: json['contents'] as String,
      replies: (json['replies'] as List<dynamic>)
          .map((e) =>
              MarketingOrderReplyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MarketingOrderDetailModelImplToJson(
        _$MarketingOrderDetailModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'writeDate': instance.writeDate,
      'storeName': instance.storeName,
      'contents': instance.contents,
      'replies': instance.replies,
    };

_$MarketingOrderReplyModelImpl _$$MarketingOrderReplyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MarketingOrderReplyModelImpl(
      replyId: (json['replyId'] as num).toInt(),
      writer: json['writer'] as String,
      writeDate: json['writeDate'] as String,
      contents: json['contents'] as String,
      isAnswered: json['isAnswered'] as bool,
      fileType: json['fileType'] as String,
      files: (json['files'] as List<dynamic>)
          .map((e) => FileData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MarketingOrderReplyModelImplToJson(
        _$MarketingOrderReplyModelImpl instance) =>
    <String, dynamic>{
      'replyId': instance.replyId,
      'writer': instance.writer,
      'writeDate': instance.writeDate,
      'contents': instance.contents,
      'isAnswered': instance.isAnswered,
      'fileType': instance.fileType,
      'files': instance.files,
    };

_$FileDataImpl _$$FileDataImplFromJson(Map<String, dynamic> json) =>
    _$FileDataImpl(
      fileId: (json['fileId'] as num).toInt(),
      originalFileName: json['originalFileName'] as String,
    );

Map<String, dynamic> _$$FileDataImplToJson(_$FileDataImpl instance) =>
    <String, dynamic>{
      'fileId': instance.fileId,
      'originalFileName': instance.originalFileName,
    };
