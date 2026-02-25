// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderResponse _$MarketingOrderResponseFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderResponse.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderResponse {
  /// 응답 설명 (예: 결과 데이터)
  String get description => throw _privateConstructorUsedError;

  /// 마케팅 오더 목록 정보
  List<MarketingOrderInfo> get contents => throw _privateConstructorUsedError;

  /// 첫 페이지 여부
  bool get first => throw _privateConstructorUsedError;

  /// 마지막 페이지 여부
  bool get last => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderResponseCopyWith<MarketingOrderResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderResponseCopyWith<$Res> {
  factory $MarketingOrderResponseCopyWith(MarketingOrderResponse value,
          $Res Function(MarketingOrderResponse) then) =
      _$MarketingOrderResponseCopyWithImpl<$Res, MarketingOrderResponse>;
  @useResult
  $Res call(
      {String description,
      List<MarketingOrderInfo> contents,
      bool first,
      bool last});
}

/// @nodoc
class _$MarketingOrderResponseCopyWithImpl<$Res,
        $Val extends MarketingOrderResponse>
    implements $MarketingOrderResponseCopyWith<$Res> {
  _$MarketingOrderResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? contents = null,
    Object? first = null,
    Object? last = null,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as List<MarketingOrderInfo>,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderResponseImplCopyWith<$Res>
    implements $MarketingOrderResponseCopyWith<$Res> {
  factory _$$MarketingOrderResponseImplCopyWith(
          _$MarketingOrderResponseImpl value,
          $Res Function(_$MarketingOrderResponseImpl) then) =
      __$$MarketingOrderResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String description,
      List<MarketingOrderInfo> contents,
      bool first,
      bool last});
}

/// @nodoc
class __$$MarketingOrderResponseImplCopyWithImpl<$Res>
    extends _$MarketingOrderResponseCopyWithImpl<$Res,
        _$MarketingOrderResponseImpl>
    implements _$$MarketingOrderResponseImplCopyWith<$Res> {
  __$$MarketingOrderResponseImplCopyWithImpl(
      _$MarketingOrderResponseImpl _value,
      $Res Function(_$MarketingOrderResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? contents = null,
    Object? first = null,
    Object? last = null,
  }) {
    return _then(_$MarketingOrderResponseImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value._contents
          : contents // ignore: cast_nullable_to_non_nullable
              as List<MarketingOrderInfo>,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderResponseImpl implements _MarketingOrderResponse {
  const _$MarketingOrderResponseImpl(
      {required this.description,
      required final List<MarketingOrderInfo> contents,
      required this.first,
      required this.last})
      : _contents = contents;

  factory _$MarketingOrderResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderResponseImplFromJson(json);

  /// 응답 설명 (예: 결과 데이터)
  @override
  final String description;

  /// 마케팅 오더 목록 정보
  final List<MarketingOrderInfo> _contents;

  /// 마케팅 오더 목록 정보
  @override
  List<MarketingOrderInfo> get contents {
    if (_contents is EqualUnmodifiableListView) return _contents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contents);
  }

  /// 첫 페이지 여부
  @override
  final bool first;

  /// 마지막 페이지 여부
  @override
  final bool last;

  @override
  String toString() {
    return 'MarketingOrderResponse(description: $description, contents: $contents, first: $first, last: $last)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderResponseImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._contents, _contents) &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.last, last) || other.last == last));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, description,
      const DeepCollectionEquality().hash(_contents), first, last);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderResponseImplCopyWith<_$MarketingOrderResponseImpl>
      get copyWith => __$$MarketingOrderResponseImplCopyWithImpl<
          _$MarketingOrderResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderResponseImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderResponse implements MarketingOrderResponse {
  const factory _MarketingOrderResponse(
      {required final String description,
      required final List<MarketingOrderInfo> contents,
      required final bool first,
      required final bool last}) = _$MarketingOrderResponseImpl;

  factory _MarketingOrderResponse.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderResponseImpl.fromJson;

  @override

  /// 응답 설명 (예: 결과 데이터)
  String get description;
  @override

  /// 마케팅 오더 목록 정보
  List<MarketingOrderInfo> get contents;
  @override

  /// 첫 페이지 여부
  bool get first;
  @override

  /// 마지막 페이지 여부
  bool get last;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderResponseImplCopyWith<_$MarketingOrderResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MarketingOrderInfo _$MarketingOrderInfoFromJson(Map<String, dynamic> json) {
  return _MarketingOrderInfo.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderInfo {
  /// 마케팅 오더 id
  int get id => throw _privateConstructorUsedError;

  /// 제목
  String get title => throw _privateConstructorUsedError;

  /// 작성 날짜 (문자열 형식, 필요에 따라 DateTime으로 변환 가능)
  String get writeDate => throw _privateConstructorUsedError;

  /// 작성자의 매장명
  String get storeName => throw _privateConstructorUsedError;

  /// 상태
  String get marketingOrderStatus => throw _privateConstructorUsedError;

  /// 본인 글 여부
  bool get isMine => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderInfoCopyWith<MarketingOrderInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderInfoCopyWith<$Res> {
  factory $MarketingOrderInfoCopyWith(
          MarketingOrderInfo value, $Res Function(MarketingOrderInfo) then) =
      _$MarketingOrderInfoCopyWithImpl<$Res, MarketingOrderInfo>;
  @useResult
  $Res call(
      {int id,
      String title,
      String writeDate,
      String storeName,
      String marketingOrderStatus,
      bool isMine});
}

/// @nodoc
class _$MarketingOrderInfoCopyWithImpl<$Res, $Val extends MarketingOrderInfo>
    implements $MarketingOrderInfoCopyWith<$Res> {
  _$MarketingOrderInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? writeDate = null,
    Object? storeName = null,
    Object? marketingOrderStatus = null,
    Object? isMine = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      marketingOrderStatus: null == marketingOrderStatus
          ? _value.marketingOrderStatus
          : marketingOrderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      isMine: null == isMine
          ? _value.isMine
          : isMine // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderInfoImplCopyWith<$Res>
    implements $MarketingOrderInfoCopyWith<$Res> {
  factory _$$MarketingOrderInfoImplCopyWith(_$MarketingOrderInfoImpl value,
          $Res Function(_$MarketingOrderInfoImpl) then) =
      __$$MarketingOrderInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      String writeDate,
      String storeName,
      String marketingOrderStatus,
      bool isMine});
}

/// @nodoc
class __$$MarketingOrderInfoImplCopyWithImpl<$Res>
    extends _$MarketingOrderInfoCopyWithImpl<$Res, _$MarketingOrderInfoImpl>
    implements _$$MarketingOrderInfoImplCopyWith<$Res> {
  __$$MarketingOrderInfoImplCopyWithImpl(_$MarketingOrderInfoImpl _value,
      $Res Function(_$MarketingOrderInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? writeDate = null,
    Object? storeName = null,
    Object? marketingOrderStatus = null,
    Object? isMine = null,
  }) {
    return _then(_$MarketingOrderInfoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      marketingOrderStatus: null == marketingOrderStatus
          ? _value.marketingOrderStatus
          : marketingOrderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      isMine: null == isMine
          ? _value.isMine
          : isMine // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderInfoImpl implements _MarketingOrderInfo {
  const _$MarketingOrderInfoImpl(
      {required this.id,
      required this.title,
      required this.writeDate,
      required this.storeName,
      required this.marketingOrderStatus,
      required this.isMine});

  factory _$MarketingOrderInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderInfoImplFromJson(json);

  /// 마케팅 오더 id
  @override
  final int id;

  /// 제목
  @override
  final String title;

  /// 작성 날짜 (문자열 형식, 필요에 따라 DateTime으로 변환 가능)
  @override
  final String writeDate;

  /// 작성자의 매장명
  @override
  final String storeName;

  /// 상태
  @override
  final String marketingOrderStatus;

  /// 본인 글 여부
  @override
  final bool isMine;

  @override
  String toString() {
    return 'MarketingOrderInfo(id: $id, title: $title, writeDate: $writeDate, storeName: $storeName, marketingOrderStatus: $marketingOrderStatus, isMine: $isMine)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.marketingOrderStatus, marketingOrderStatus) ||
                other.marketingOrderStatus == marketingOrderStatus) &&
            (identical(other.isMine, isMine) || other.isMine == isMine));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, writeDate, storeName,
      marketingOrderStatus, isMine);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderInfoImplCopyWith<_$MarketingOrderInfoImpl> get copyWith =>
      __$$MarketingOrderInfoImplCopyWithImpl<_$MarketingOrderInfoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderInfoImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderInfo implements MarketingOrderInfo {
  const factory _MarketingOrderInfo(
      {required final int id,
      required final String title,
      required final String writeDate,
      required final String storeName,
      required final String marketingOrderStatus,
      required final bool isMine}) = _$MarketingOrderInfoImpl;

  factory _MarketingOrderInfo.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderInfoImpl.fromJson;

  @override

  /// 마케팅 오더 id
  int get id;
  @override

  /// 제목
  String get title;
  @override

  /// 작성 날짜 (문자열 형식, 필요에 따라 DateTime으로 변환 가능)
  String get writeDate;
  @override

  /// 작성자의 매장명
  String get storeName;
  @override

  /// 상태
  String get marketingOrderStatus;
  @override

  /// 본인 글 여부
  bool get isMine;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderInfoImplCopyWith<_$MarketingOrderInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
