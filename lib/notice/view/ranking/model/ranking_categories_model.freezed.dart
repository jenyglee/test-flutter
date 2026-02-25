// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_categories_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankingCategoriesModel _$RankingCategoriesModelFromJson(
    Map<String, dynamic> json) {
  return _RankingCategoriesModel.fromJson(json);
}

/// @nodoc
mixin _$RankingCategoriesModel {
  int get id => throw _privateConstructorUsedError;
  String get name =>
      throw _privateConstructorUsedError; // 카테고리명 SALES(매출), HEADKER(객수), WORKING(역사), SHOPPING(쇼핑), COUNTRY(전국)
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankingCategoriesModelCopyWith<RankingCategoriesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingCategoriesModelCopyWith<$Res> {
  factory $RankingCategoriesModelCopyWith(RankingCategoriesModel value,
          $Res Function(RankingCategoriesModel) then) =
      _$RankingCategoriesModelCopyWithImpl<$Res, RankingCategoriesModel>;
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class _$RankingCategoriesModelCopyWithImpl<$Res,
        $Val extends RankingCategoriesModel>
    implements $RankingCategoriesModelCopyWith<$Res> {
  _$RankingCategoriesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankingCategoriesModelImplCopyWith<$Res>
    implements $RankingCategoriesModelCopyWith<$Res> {
  factory _$$RankingCategoriesModelImplCopyWith(
          _$RankingCategoriesModelImpl value,
          $Res Function(_$RankingCategoriesModelImpl) then) =
      __$$RankingCategoriesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class __$$RankingCategoriesModelImplCopyWithImpl<$Res>
    extends _$RankingCategoriesModelCopyWithImpl<$Res,
        _$RankingCategoriesModelImpl>
    implements _$$RankingCategoriesModelImplCopyWith<$Res> {
  __$$RankingCategoriesModelImplCopyWithImpl(
      _$RankingCategoriesModelImpl _value,
      $Res Function(_$RankingCategoriesModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_$RankingCategoriesModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingCategoriesModelImpl implements _RankingCategoriesModel {
  const _$RankingCategoriesModelImpl(
      {required this.id, required this.name, required this.code});

  factory _$RankingCategoriesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingCategoriesModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
// 카테고리명 SALES(매출), HEADKER(객수), WORKING(역사), SHOPPING(쇼핑), COUNTRY(전국)
  @override
  final String code;

  @override
  String toString() {
    return 'RankingCategoriesModel(id: $id, name: $name, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingCategoriesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingCategoriesModelImplCopyWith<_$RankingCategoriesModelImpl>
      get copyWith => __$$RankingCategoriesModelImplCopyWithImpl<
          _$RankingCategoriesModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingCategoriesModelImplToJson(
      this,
    );
  }
}

abstract class _RankingCategoriesModel implements RankingCategoriesModel {
  const factory _RankingCategoriesModel(
      {required final int id,
      required final String name,
      required final String code}) = _$RankingCategoriesModelImpl;

  factory _RankingCategoriesModel.fromJson(Map<String, dynamic> json) =
      _$RankingCategoriesModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override // 카테고리명 SALES(매출), HEADKER(객수), WORKING(역사), SHOPPING(쇼핑), COUNTRY(전국)
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$RankingCategoriesModelImplCopyWith<_$RankingCategoriesModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
