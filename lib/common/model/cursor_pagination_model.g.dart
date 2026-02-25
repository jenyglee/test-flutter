// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_pagination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CursorPagination<T> _$CursorPaginationFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    CursorPagination<T>(
      code: json['code'] as String,
      message: json['message'] as String,
      data: CursorPaginationData<T>.fromJson(
          json['data'] as Map<String, dynamic>, (value) => fromJsonT(value)),
    );

CursorPaginationData<T> _$CursorPaginationDataFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    CursorPaginationData<T>(
      contents: (json['contents'] as List<dynamic>?)?.map(fromJsonT).toList(),
      page: (json['page'] as num).toInt(),
      last: json['last'] as bool,
      first: json['first'] as bool,
    );

CursorPaginationMeta _$CursorPaginationMetaFromJson(
        Map<String, dynamic> json) =>
    CursorPaginationMeta(
      page: (json['page'] as num).toInt(),
      first: json['first'] as bool,
      last: json['last'] as bool,
    );

Map<String, dynamic> _$CursorPaginationMetaToJson(
        CursorPaginationMeta instance) =>
    <String, dynamic>{
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

CursorPaginationMeta2 _$CursorPaginationMeta2FromJson(
        Map<String, dynamic> json) =>
    CursorPaginationMeta2(
      page: (json['page'] as num).toInt(),
      first: json['first'] as bool,
      last: json['last'] as bool,
    );

Map<String, dynamic> _$CursorPaginationMeta2ToJson(
        CursorPaginationMeta2 instance) =>
    <String, dynamic>{
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };
