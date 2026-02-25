// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response_test.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponseTest<T> _$ApiResponseTestFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    ApiResponseTest<T>(
      code: json['code'] as String,
      message: json['message'] as String,
      errors: (json['errors'] as List<dynamic>).map(fromJsonT).toList(),
    );

Map<String, dynamic> _$ApiResponseTestToJson<T>(
  ApiResponseTest<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'code': instance.code,
      'errors': instance.errors.map(toJsonT).toList(),
      'message': instance.message,
    };
