// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_edit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderEditModel _$MarketingOrderEditModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderEditModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderEditModel {
  /// 지점명
  String get storeName => throw _privateConstructorUsedError;

  /// 작성자
  String get writer => throw _privateConstructorUsedError;

  /// 전화번호
  String get phoneNumber => throw _privateConstructorUsedError;

  /// 요청 구분 id
  int get categoryId => throw _privateConstructorUsedError;

  /// 요청 구분 이름
  String get categoryName => throw _privateConstructorUsedError;

  /// 제목
  String get title => throw _privateConstructorUsedError;

  /// 내용
  String get contents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderEditModelCopyWith<MarketingOrderEditModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderEditModelCopyWith<$Res> {
  factory $MarketingOrderEditModelCopyWith(MarketingOrderEditModel value,
          $Res Function(MarketingOrderEditModel) then) =
      _$MarketingOrderEditModelCopyWithImpl<$Res, MarketingOrderEditModel>;
  @useResult
  $Res call(
      {String storeName,
      String writer,
      String phoneNumber,
      int categoryId,
      String categoryName,
      String title,
      String contents});
}

/// @nodoc
class _$MarketingOrderEditModelCopyWithImpl<$Res,
        $Val extends MarketingOrderEditModel>
    implements $MarketingOrderEditModelCopyWith<$Res> {
  _$MarketingOrderEditModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeName = null,
    Object? writer = null,
    Object? phoneNumber = null,
    Object? categoryId = null,
    Object? categoryName = null,
    Object? title = null,
    Object? contents = null,
  }) {
    return _then(_value.copyWith(
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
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
abstract class _$$MarketingOrderEditModelImplCopyWith<$Res>
    implements $MarketingOrderEditModelCopyWith<$Res> {
  factory _$$MarketingOrderEditModelImplCopyWith(
          _$MarketingOrderEditModelImpl value,
          $Res Function(_$MarketingOrderEditModelImpl) then) =
      __$$MarketingOrderEditModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String storeName,
      String writer,
      String phoneNumber,
      int categoryId,
      String categoryName,
      String title,
      String contents});
}

/// @nodoc
class __$$MarketingOrderEditModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderEditModelCopyWithImpl<$Res,
        _$MarketingOrderEditModelImpl>
    implements _$$MarketingOrderEditModelImplCopyWith<$Res> {
  __$$MarketingOrderEditModelImplCopyWithImpl(
      _$MarketingOrderEditModelImpl _value,
      $Res Function(_$MarketingOrderEditModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeName = null,
    Object? writer = null,
    Object? phoneNumber = null,
    Object? categoryId = null,
    Object? categoryName = null,
    Object? title = null,
    Object? contents = null,
  }) {
    return _then(_$MarketingOrderEditModelImpl(
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$MarketingOrderEditModelImpl implements _MarketingOrderEditModel {
  _$MarketingOrderEditModelImpl(
      {required this.storeName,
      required this.writer,
      required this.phoneNumber,
      required this.categoryId,
      required this.categoryName,
      required this.title,
      required this.contents});

  factory _$MarketingOrderEditModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderEditModelImplFromJson(json);

  /// 지점명
  @override
  final String storeName;

  /// 작성자
  @override
  final String writer;

  /// 전화번호
  @override
  final String phoneNumber;

  /// 요청 구분 id
  @override
  final int categoryId;

  /// 요청 구분 이름
  @override
  final String categoryName;

  /// 제목
  @override
  final String title;

  /// 내용
  @override
  final String contents;

  @override
  String toString() {
    return 'MarketingOrderEditModel(storeName: $storeName, writer: $writer, phoneNumber: $phoneNumber, categoryId: $categoryId, categoryName: $categoryName, title: $title, contents: $contents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderEditModelImpl &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.writer, writer) || other.writer == writer) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.contents, contents) ||
                other.contents == contents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, storeName, writer, phoneNumber,
      categoryId, categoryName, title, contents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderEditModelImplCopyWith<_$MarketingOrderEditModelImpl>
      get copyWith => __$$MarketingOrderEditModelImplCopyWithImpl<
          _$MarketingOrderEditModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderEditModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderEditModel implements MarketingOrderEditModel {
  factory _MarketingOrderEditModel(
      {required final String storeName,
      required final String writer,
      required final String phoneNumber,
      required final int categoryId,
      required final String categoryName,
      required final String title,
      required final String contents}) = _$MarketingOrderEditModelImpl;

  factory _MarketingOrderEditModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderEditModelImpl.fromJson;

  @override

  /// 지점명
  String get storeName;
  @override

  /// 작성자
  String get writer;
  @override

  /// 전화번호
  String get phoneNumber;
  @override

  /// 요청 구분 id
  int get categoryId;
  @override

  /// 요청 구분 이름
  String get categoryName;
  @override

  /// 제목
  String get title;
  @override

  /// 내용
  String get contents;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderEditModelImplCopyWith<_$MarketingOrderEditModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
