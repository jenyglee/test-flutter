import 'package:json_annotation/json_annotation.dart';

part 'error_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ErrorResponse<T> {
  final String message;
  final List<T> errors;
  final String code;

  ErrorResponse({
    required this.message,
    required this.errors,
    required this.code,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      message: json['message'] ?? '',
      errors: json['errors'] ?? [],
      code: json['code'] ?? '',
    );
  }
}
