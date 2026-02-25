// lib/models/pagination_data.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_data.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class PaginatedData<T> {
  final bool first;
  final bool last;
  final List<T>? contents;

  PaginatedData({
    required this.first,
    required this.last,
    this.contents,
  });

  factory PaginatedData.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$PaginatedDataFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PaginatedDataToJson(this, toJsonT);
}
