// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_write_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderWriteModel _$MarketingOrderWriteModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderWriteModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderWriteModel {
  String get categoryId => throw _privateConstructorUsedError; // 카테고리 아이디
  String get name => throw _privateConstructorUsedError; // 카테고리 명
  String get titleHint => throw _privateConstructorUsedError; // 제목 힌트
  String get contentsHint => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderWriteModelCopyWith<MarketingOrderWriteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderWriteModelCopyWith<$Res> {
  factory $MarketingOrderWriteModelCopyWith(MarketingOrderWriteModel value,
          $Res Function(MarketingOrderWriteModel) then) =
      _$MarketingOrderWriteModelCopyWithImpl<$Res, MarketingOrderWriteModel>;
  @useResult
  $Res call(
      {String categoryId, String name, String titleHint, String contentsHint});
}

/// @nodoc
class _$MarketingOrderWriteModelCopyWithImpl<$Res,
        $Val extends MarketingOrderWriteModel>
    implements $MarketingOrderWriteModelCopyWith<$Res> {
  _$MarketingOrderWriteModelCopyWithImpl(this._value, this._then);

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
              as String,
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
abstract class _$$MarketingOrderWriteModelImplCopyWith<$Res>
    implements $MarketingOrderWriteModelCopyWith<$Res> {
  factory _$$MarketingOrderWriteModelImplCopyWith(
          _$MarketingOrderWriteModelImpl value,
          $Res Function(_$MarketingOrderWriteModelImpl) then) =
      __$$MarketingOrderWriteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String categoryId, String name, String titleHint, String contentsHint});
}

/// @nodoc
class __$$MarketingOrderWriteModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderWriteModelCopyWithImpl<$Res,
        _$MarketingOrderWriteModelImpl>
    implements _$$MarketingOrderWriteModelImplCopyWith<$Res> {
  __$$MarketingOrderWriteModelImplCopyWithImpl(
      _$MarketingOrderWriteModelImpl _value,
      $Res Function(_$MarketingOrderWriteModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? name = null,
    Object? titleHint = null,
    Object? contentsHint = null,
  }) {
    return _then(_$MarketingOrderWriteModelImpl(
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$MarketingOrderWriteModelImpl implements _MarketingOrderWriteModel {
  _$MarketingOrderWriteModelImpl(
      {required this.categoryId,
      required this.name,
      required this.titleHint,
      required this.contentsHint});

  factory _$MarketingOrderWriteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderWriteModelImplFromJson(json);

  @override
  final String categoryId;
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
    return 'MarketingOrderWriteModel(categoryId: $categoryId, name: $name, titleHint: $titleHint, contentsHint: $contentsHint)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderWriteModelImpl &&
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
  _$$MarketingOrderWriteModelImplCopyWith<_$MarketingOrderWriteModelImpl>
      get copyWith => __$$MarketingOrderWriteModelImplCopyWithImpl<
          _$MarketingOrderWriteModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderWriteModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderWriteModel implements MarketingOrderWriteModel {
  factory _MarketingOrderWriteModel(
      {required final String categoryId,
      required final String name,
      required final String titleHint,
      required final String contentsHint}) = _$MarketingOrderWriteModelImpl;

  factory _MarketingOrderWriteModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderWriteModelImpl.fromJson;

  @override
  String get categoryId;
  @override // 카테고리 아이디
  String get name;
  @override // 카테고리 명
  String get titleHint;
  @override // 제목 힌트
  String get contentsHint;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderWriteModelImplCopyWith<_$MarketingOrderWriteModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
