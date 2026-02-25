// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderRequestModel _$MarketingOrderRequestModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderRequestModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderRequestModel {
  String get phoneNumber => throw _privateConstructorUsedError; // 폰넘버
  int get categoryId => throw _privateConstructorUsedError; // 카테고리 아이디
  String get title => throw _privateConstructorUsedError; // 제목
  String get contents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderRequestModelCopyWith<MarketingOrderRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderRequestModelCopyWith<$Res> {
  factory $MarketingOrderRequestModelCopyWith(MarketingOrderRequestModel value,
          $Res Function(MarketingOrderRequestModel) then) =
      _$MarketingOrderRequestModelCopyWithImpl<$Res,
          MarketingOrderRequestModel>;
  @useResult
  $Res call(
      {String phoneNumber, int categoryId, String title, String contents});
}

/// @nodoc
class _$MarketingOrderRequestModelCopyWithImpl<$Res,
        $Val extends MarketingOrderRequestModel>
    implements $MarketingOrderRequestModelCopyWith<$Res> {
  _$MarketingOrderRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? categoryId = null,
    Object? title = null,
    Object? contents = null,
  }) {
    return _then(_value.copyWith(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderRequestModelImplCopyWith<$Res>
    implements $MarketingOrderRequestModelCopyWith<$Res> {
  factory _$$MarketingOrderRequestModelImplCopyWith(
          _$MarketingOrderRequestModelImpl value,
          $Res Function(_$MarketingOrderRequestModelImpl) then) =
      __$$MarketingOrderRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String phoneNumber, int categoryId, String title, String contents});
}

/// @nodoc
class __$$MarketingOrderRequestModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderRequestModelCopyWithImpl<$Res,
        _$MarketingOrderRequestModelImpl>
    implements _$$MarketingOrderRequestModelImplCopyWith<$Res> {
  __$$MarketingOrderRequestModelImplCopyWithImpl(
      _$MarketingOrderRequestModelImpl _value,
      $Res Function(_$MarketingOrderRequestModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? categoryId = null,
    Object? title = null,
    Object? contents = null,
  }) {
    return _then(_$MarketingOrderRequestModelImpl(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderRequestModelImpl implements _MarketingOrderRequestModel {
  _$MarketingOrderRequestModelImpl(
      {required this.phoneNumber,
      required this.categoryId,
      required this.title,
      required this.contents});

  factory _$MarketingOrderRequestModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MarketingOrderRequestModelImplFromJson(json);

  @override
  final String phoneNumber;
// 폰넘버
  @override
  final int categoryId;
// 카테고리 아이디
  @override
  final String title;
// 제목
  @override
  final String contents;

  @override
  String toString() {
    return 'MarketingOrderRequestModel(phoneNumber: $phoneNumber, categoryId: $categoryId, title: $title, contents: $contents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderRequestModelImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.contents, contents) ||
                other.contents == contents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, phoneNumber, categoryId, title, contents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderRequestModelImplCopyWith<_$MarketingOrderRequestModelImpl>
      get copyWith => __$$MarketingOrderRequestModelImplCopyWithImpl<
          _$MarketingOrderRequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderRequestModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderRequestModel
    implements MarketingOrderRequestModel {
  factory _MarketingOrderRequestModel(
      {required final String phoneNumber,
      required final int categoryId,
      required final String title,
      required final String contents}) = _$MarketingOrderRequestModelImpl;

  factory _MarketingOrderRequestModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderRequestModelImpl.fromJson;

  @override
  String get phoneNumber;
  @override // 폰넘버
  int get categoryId;
  @override // 카테고리 아이디
  String get title;
  @override // 제목
  String get contents;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderRequestModelImplCopyWith<_$MarketingOrderRequestModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
