// lib/models/api_response.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plandar/common/network/pagination_data.dart';

part 'api_response_paging.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponsePaging<T> {
  final String code;
  final String message;
  final List<T>? errors;
  PaginatedData<T>? data;

  ApiResponsePaging({
    required this.code,
    required this.message,
    this.errors,
    this.data,
  });

  factory ApiResponsePaging.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$ApiResponsePagingFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponsePagingToJson(this, toJsonT);
}
