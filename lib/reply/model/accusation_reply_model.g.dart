// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accusation_reply_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AccusationReplyModelImpl _$$AccusationReplyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AccusationReplyModelImpl(
      accusationCount: (json['accusationCount'] as num).toInt(),
      limitedDays: (json['limitedDays'] as num).toInt(),
    );

Map<String, dynamic> _$$AccusationReplyModelImplToJson(
        _$AccusationReplyModelImpl instance) =>
    <String, dynamic>{
      'accusationCount': instance.accusationCount,
      'limitedDays': instance.limitedDays,
    };
