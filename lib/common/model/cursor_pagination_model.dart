import 'package:json_annotation/json_annotation.dart';

part 'cursor_pagination_model.g.dart';

abstract class CursorPaginationBase {}

class CursorPaginationError extends CursorPaginationBase {
  final String message;

  CursorPaginationError({
    required this.message,
  });
}

class CursorPaginationLoading extends CursorPaginationBase {}

@JsonSerializable(genericArgumentFactories: true, createToJson: false)
class CursorPagination<T> extends CursorPaginationBase {
  // final CursorPaginationMeta meta;
  final String code;
  final String message;
  final CursorPaginationData<T> data;
  // final int page;
  // final bool first;
  // final bool last;

  CursorPagination({
    // required this.meta,
    required this.code,
    required this.message,
    required this.data,
  });

  CursorPagination copyWith({
    final String? code,
    final String? message,
    final dynamic data,
  }) {
    return CursorPagination<T>(
      code: code ?? this.code,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory CursorPagination.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) {
    return _$CursorPaginationFromJson(json, fromJsonT);
  }
}

@JsonSerializable(genericArgumentFactories: true, createToJson: false)
class CursorPaginationData<T> {
  final List<T>? contents;
  final int page;
  final bool first;
  final bool last;

  CursorPaginationData({
    // required this.meta,
    required this.contents,
    required this.page,
    required this.last,
    required this.first,
  });
  CursorPaginationData copyWith({
    final List<T>? contents,
    final int? page,
    final bool? first,
    final bool? last,
  }) {
    return CursorPaginationData<T>(
      contents: contents ?? this.contents,
      page: page ?? this.page,
      last: last ?? this.last,
      first: first ?? this.first,
    );
  }

  factory CursorPaginationData.fromJson(
      Map<String, dynamic> json, T Function(Object? json) fromJsonT) {
    return _$CursorPaginationDataFromJson(json, fromJsonT);
  }
}

@JsonSerializable()
class CursorPaginationMeta {
  final int page;
  final bool first;
  final bool last;

  CursorPaginationMeta({
    required this.page,
    required this.first,
    required this.last,
  });

  CursorPaginationMeta copyWith({
    int? page,
    bool? first,
    bool? last,
  }) {
    return CursorPaginationMeta(
      page: page ?? this.page,
      first: first ?? this.first,
      last: last ?? this.last,
    );
  }

  factory CursorPaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$CursorPaginationMetaFromJson(json);
}

@JsonSerializable()
class CursorPaginationMeta2 {
  final int page;
  final bool first;
  final bool last;

  CursorPaginationMeta2({
    required this.page,
    required this.first,
    required this.last,
  });

  CursorPaginationMeta2 copyWith({
    int? page,
    bool? first,
    bool? last,
  }) {
    return CursorPaginationMeta2(
      page: page ?? this.page,
      first: first ?? this.first,
      last: last ?? this.last,
    );
  }

  factory CursorPaginationMeta2.fromJson(Map<String, dynamic> json) =>
      _$CursorPaginationMeta2FromJson(json);
}

// 새로고침 할때
class CursorPaginationRefetching<T> extends CursorPagination<T> {
  CursorPaginationRefetching({
    required super.code,
    required super.message,
    required super.data,
  });
}

// 리스트의 맨 아래로 내려서
// 추가 데이터를 요청하는중
class CursorPaginationFetchingMore<T> extends CursorPagination<T> {
  CursorPaginationFetchingMore({
    required super.code,
    required super.message,
    required super.data,
  });
}
