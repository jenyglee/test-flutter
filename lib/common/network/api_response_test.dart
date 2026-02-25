import 'package:json_annotation/json_annotation.dart';

part 'api_response_test.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponseTest<T> {
  final String code;
  final List<T> errors;
  final String message;

  ApiResponseTest({
    required this.code,
    required this.message,
    required this.errors,
  });

  factory ApiResponseTest.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$ApiResponseTestFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseTestToJson(this, toJsonT);
}
