// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ArchiveCategoriesModelImpl _$$ArchiveCategoriesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ArchiveCategoriesModelImpl(
      archiveCategoryId: (json['archiveCategoryId'] as num).toInt(),
      name: json['name'] as String,
      thumbnailExposureYn: json['thumbnailExposureYn'] as bool,
    );

Map<String, dynamic> _$$ArchiveCategoriesModelImplToJson(
        _$ArchiveCategoriesModelImpl instance) =>
    <String, dynamic>{
      'archiveCategoryId': instance.archiveCategoryId,
      'name': instance.name,
      'thumbnailExposureYn': instance.thumbnailExposureYn,
    };
