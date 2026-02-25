// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankingStatusModel _$RankingStatusModelFromJson(Map<String, dynamic> json) {
  return _RankingStatusModel.fromJson(json);
}

/// @nodoc
mixin _$RankingStatusModel {
  bool get hasData => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankingStatusModelCopyWith<RankingStatusModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingStatusModelCopyWith<$Res> {
  factory $RankingStatusModelCopyWith(
          RankingStatusModel value, $Res Function(RankingStatusModel) then) =
      _$RankingStatusModelCopyWithImpl<$Res, RankingStatusModel>;
  @useResult
  $Res call({bool hasData});
}

/// @nodoc
class _$RankingStatusModelCopyWithImpl<$Res, $Val extends RankingStatusModel>
    implements $RankingStatusModelCopyWith<$Res> {
  _$RankingStatusModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasData = null,
  }) {
    return _then(_value.copyWith(
      hasData: null == hasData
          ? _value.hasData
          : hasData // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankingStatusModelImplCopyWith<$Res>
    implements $RankingStatusModelCopyWith<$Res> {
  factory _$$RankingStatusModelImplCopyWith(_$RankingStatusModelImpl value,
          $Res Function(_$RankingStatusModelImpl) then) =
      __$$RankingStatusModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool hasData});
}

/// @nodoc
class __$$RankingStatusModelImplCopyWithImpl<$Res>
    extends _$RankingStatusModelCopyWithImpl<$Res, _$RankingStatusModelImpl>
    implements _$$RankingStatusModelImplCopyWith<$Res> {
  __$$RankingStatusModelImplCopyWithImpl(_$RankingStatusModelImpl _value,
      $Res Function(_$RankingStatusModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasData = null,
  }) {
    return _then(_$RankingStatusModelImpl(
      hasData: null == hasData
          ? _value.hasData
          : hasData // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingStatusModelImpl implements _RankingStatusModel {
  const _$RankingStatusModelImpl({required this.hasData});

  factory _$RankingStatusModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingStatusModelImplFromJson(json);

  @override
  final bool hasData;

  @override
  String toString() {
    return 'RankingStatusModel(hasData: $hasData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingStatusModelImpl &&
            (identical(other.hasData, hasData) || other.hasData == hasData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, hasData);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingStatusModelImplCopyWith<_$RankingStatusModelImpl> get copyWith =>
      __$$RankingStatusModelImplCopyWithImpl<_$RankingStatusModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingStatusModelImplToJson(
      this,
    );
  }
}

abstract class _RankingStatusModel implements RankingStatusModel {
  const factory _RankingStatusModel({required final bool hasData}) =
      _$RankingStatusModelImpl;

  factory _RankingStatusModel.fromJson(Map<String, dynamic> json) =
      _$RankingStatusModelImpl.fromJson;

  @override
  bool get hasData;
  @override
  @JsonKey(ignore: true)
  _$$RankingStatusModelImplCopyWith<_$RankingStatusModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
