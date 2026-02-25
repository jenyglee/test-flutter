// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ArchiveModelImpl _$$ArchiveModelImplFromJson(Map<String, dynamic> json) =>
    _$ArchiveModelImpl(
      archiveId: (json['archiveId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      thumbnailExposureYn: json['thumbnailExposureYn'] as bool,
      approvedReplyYn: json['approvedReplyYn'] as bool,
    );

Map<String, dynamic> _$$ArchiveModelImplToJson(_$ArchiveModelImpl instance) =>
    <String, dynamic>{
      'archiveId': instance.archiveId,
      'categoryName': instance.categoryName,
      'title': instance.title,
      'thumbnailUrl': instance.thumbnailUrl,
      'thumbnailExposureYn': instance.thumbnailExposureYn,
      'approvedReplyYn': instance.approvedReplyYn,
    };
