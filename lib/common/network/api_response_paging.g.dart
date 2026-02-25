// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response_paging.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponsePaging<T> _$ApiResponsePagingFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    ApiResponsePaging<T>(
      code: json['code'] as String,
      message: json['message'] as String,
      errors: (json['errors'] as List<dynamic>?)?.map(fromJsonT).toList(),
      data: json['data'] == null
          ? null
          : PaginatedData<T>.fromJson(json['data'] as Map<String, dynamic>,
              (value) => fromJsonT(value)),
    );

Map<String, dynamic> _$ApiResponsePagingToJson<T>(
  ApiResponsePaging<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'errors': instance.errors?.map(toJsonT).toList(),
      'data': instance.data?.toJson(
        (value) => toJsonT(value),
      ),
    };
