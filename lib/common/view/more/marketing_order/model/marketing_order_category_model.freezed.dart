// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderCategoryModel _$MarketingOrderCategoryModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderCategoryModel {
  int get categoryId => throw _privateConstructorUsedError; // 카테고리 아이디
  String get name => throw _privateConstructorUsedError; // 카테고리 명
  String get titleHint => throw _privateConstructorUsedError; // 제목 힌트
  String get contentsHint => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderCategoryModelCopyWith<MarketingOrderCategoryModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderCategoryModelCopyWith<$Res> {
  factory $MarketingOrderCategoryModelCopyWith(
          MarketingOrderCategoryModel value,
          $Res Function(MarketingOrderCategoryModel) then) =
      _$MarketingOrderCategoryModelCopyWithImpl<$Res,
          MarketingOrderCategoryModel>;
  @useResult
  $Res call(
      {int categoryId, String name, String titleHint, String contentsHint});
}

/// @nodoc
class _$MarketingOrderCategoryModelCopyWithImpl<$Res,
        $Val extends MarketingOrderCategoryModel>
    implements $MarketingOrderCategoryModelCopyWith<$Res> {
  _$MarketingOrderCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? name = null,
    Object? titleHint = null,
    Object? contentsHint = null,
  }) {
    return _then(_value.copyWith(
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      titleHint: null == titleHint
          ? _value.titleHint
          : titleHint // ignore: cast_nullable_to_non_nullable
              as String,
      contentsHint: null == contentsHint
          ? _value.contentsHint
          : contentsHint // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderCategoryModelImplCopyWith<$Res>
    implements $MarketingOrderCategoryModelCopyWith<$Res> {
  factory _$$MarketingOrderCategoryModelImplCopyWith(
          _$MarketingOrderCategoryModelImpl value,
          $Res Function(_$MarketingOrderCategoryModelImpl) then) =
      __$$MarketingOrderCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int categoryId, String name, String titleHint, String contentsHint});
}

/// @nodoc
class __$$MarketingOrderCategoryModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderCategoryModelCopyWithImpl<$Res,
        _$MarketingOrderCategoryModelImpl>
    implements _$$MarketingOrderCategoryModelImplCopyWith<$Res> {
  __$$MarketingOrderCategoryModelImplCopyWithImpl(
      _$MarketingOrderCategoryModelImpl _value,
      $Res Function(_$MarketingOrderCategoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? name = null,
    Object? titleHint = null,
    Object? contentsHint = null,
  }) {
    return _then(_$MarketingOrderCategoryModelImpl(
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      titleHint: null == titleHint
          ? _value.titleHint
          : titleHint // ignore: cast_nullable_to_non_nullable
              as String,
      contentsHint: null == contentsHint
          ? _value.contentsHint
          : contentsHint // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderCategoryModelImpl
    implements _MarketingOrderCategoryModel {
  _$MarketingOrderCategoryModelImpl(
      {required this.categoryId,
      required this.name,
      required this.titleHint,
      required this.contentsHint});

  factory _$MarketingOrderCategoryModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MarketingOrderCategoryModelImplFromJson(json);

  @override
  final int categoryId;
// 카테고리 아이디
  @override
  final String name;
// 카테고리 명
  @override
  final String titleHint;
// 제목 힌트
  @override
  final String contentsHint;

  @override
  String toString() {
    return 'MarketingOrderCategoryModel(categoryId: $categoryId, name: $name, titleHint: $titleHint, contentsHint: $contentsHint)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderCategoryModelImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.titleHint, titleHint) ||
                other.titleHint == titleHint) &&
            (identical(other.contentsHint, contentsHint) ||
                other.contentsHint == contentsHint));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, categoryId, name, titleHint, contentsHint);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderCategoryModelImplCopyWith<_$MarketingOrderCategoryModelImpl>
      get copyWith => __$$MarketingOrderCategoryModelImplCopyWithImpl<
          _$MarketingOrderCategoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderCategoryModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderCategoryModel
    implements MarketingOrderCategoryModel {
  factory _MarketingOrderCategoryModel(
      {required final int categoryId,
      required final String name,
      required final String titleHint,
      required final String contentsHint}) = _$MarketingOrderCategoryModelImpl;

  factory _MarketingOrderCategoryModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderCategoryModelImpl.fromJson;

  @override
  int get categoryId;
  @override // 카테고리 아이디
  String get name;
  @override // 카테고리 명
  String get titleHint;
  @override // 제목 힌트
  String get contentsHint;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderCategoryModelImplCopyWith<_$MarketingOrderCategoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
