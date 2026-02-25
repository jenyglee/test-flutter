// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_filelist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ArchiveFileListModelImpl _$$ArchiveFileListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ArchiveFileListModelImpl(
      archiveFileId: (json['archiveFileId'] as num).toInt(),
      archiveOriginalFileName: json['archiveOriginalFileName'] as String,
    );

Map<String, dynamic> _$$ArchiveFileListModelImplToJson(
        _$ArchiveFileListModelImpl instance) =>
    <String, dynamic>{
      'archiveFileId': instance.archiveFileId,
      'archiveOriginalFileName': instance.archiveOriginalFileName,
    };
