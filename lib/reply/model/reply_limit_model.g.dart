// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reply_limit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReplyLimitModelImpl _$$ReplyLimitModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ReplyLimitModelImpl(
      accusationCount: (json['accusationCount'] as num).toInt(),
      limitedDays: (json['limitedDays'] as num).toInt(),
      visibleYn: json['visibleYn'] as bool,
    );

Map<String, dynamic> _$$ReplyLimitModelImplToJson(
        _$ReplyLimitModelImpl instance) =>
    <String, dynamic>{
      'accusationCount': instance.accusationCount,
      'limitedDays': instance.limitedDays,
      'visibleYn': instance.visibleYn,
    };
