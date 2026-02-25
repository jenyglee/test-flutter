// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_tutor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RequestTutorModelImpl _$$RequestTutorModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RequestTutorModelImpl(
      id: (json['id'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      contents: json['contents'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
    );

Map<String, dynamic> _$$RequestTutorModelImplToJson(
        _$RequestTutorModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryName': instance.categoryName,
      'contents': instance.contents,
      'title': instance.title,
      'thumbnailUrl': instance.thumbnailUrl,
    };
