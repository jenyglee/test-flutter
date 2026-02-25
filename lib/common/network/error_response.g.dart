// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorResponse<T> _$ErrorResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    ErrorResponse<T>(
      message: json['message'] as String,
      errors: (json['errors'] as List<dynamic>).map(fromJsonT).toList(),
      code: json['code'] as String,
    );

Map<String, dynamic> _$ErrorResponseToJson<T>(
  ErrorResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'message': instance.message,
      'errors': instance.errors.map(toJsonT).toList(),
      'code': instance.code,
    };
