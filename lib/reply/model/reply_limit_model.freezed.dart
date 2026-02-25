// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reply_limit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReplyLimitModel _$ReplyLimitModelFromJson(Map<String, dynamic> json) {
  return _ReplyLimitModel.fromJson(json);
}

/// @nodoc
mixin _$ReplyLimitModel {
  int get accusationCount => throw _privateConstructorUsedError; // 신고 횟수
  int get limitedDays => throw _privateConstructorUsedError; // 이용 제한 일자
  bool get visibleYn => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReplyLimitModelCopyWith<ReplyLimitModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReplyLimitModelCopyWith<$Res> {
  factory $ReplyLimitModelCopyWith(
          ReplyLimitModel value, $Res Function(ReplyLimitModel) then) =
      _$ReplyLimitModelCopyWithImpl<$Res, ReplyLimitModel>;
  @useResult
  $Res call({int accusationCount, int limitedDays, bool visibleYn});
}

/// @nodoc
class _$ReplyLimitModelCopyWithImpl<$Res, $Val extends ReplyLimitModel>
    implements $ReplyLimitModelCopyWith<$Res> {
  _$ReplyLimitModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accusationCount = null,
    Object? limitedDays = null,
    Object? visibleYn = null,
  }) {
    return _then(_value.copyWith(
      accusationCount: null == accusationCount
          ? _value.accusationCount
          : accusationCount // ignore: cast_nullable_to_non_nullable
              as int,
      limitedDays: null == limitedDays
          ? _value.limitedDays
          : limitedDays // ignore: cast_nullable_to_non_nullable
              as int,
      visibleYn: null == visibleYn
          ? _value.visibleYn
          : visibleYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReplyLimitModelImplCopyWith<$Res>
    implements $ReplyLimitModelCopyWith<$Res> {
  factory _$$ReplyLimitModelImplCopyWith(_$ReplyLimitModelImpl value,
          $Res Function(_$ReplyLimitModelImpl) then) =
      __$$ReplyLimitModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int accusationCount, int limitedDays, bool visibleYn});
}

/// @nodoc
class __$$ReplyLimitModelImplCopyWithImpl<$Res>
    extends _$ReplyLimitModelCopyWithImpl<$Res, _$ReplyLimitModelImpl>
    implements _$$ReplyLimitModelImplCopyWith<$Res> {
  __$$ReplyLimitModelImplCopyWithImpl(
      _$ReplyLimitModelImpl _value, $Res Function(_$ReplyLimitModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accusationCount = null,
    Object? limitedDays = null,
    Object? visibleYn = null,
  }) {
    return _then(_$ReplyLimitModelImpl(
      accusationCount: null == accusationCount
          ? _value.accusationCount
          : accusationCount // ignore: cast_nullable_to_non_nullable
              as int,
      limitedDays: null == limitedDays
          ? _value.limitedDays
          : limitedDays // ignore: cast_nullable_to_non_nullable
              as int,
      visibleYn: null == visibleYn
          ? _value.visibleYn
          : visibleYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReplyLimitModelImpl implements _ReplyLimitModel {
  _$ReplyLimitModelImpl(
      {required this.accusationCount,
      required this.limitedDays,
      required this.visibleYn});

  factory _$ReplyLimitModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReplyLimitModelImplFromJson(json);

  @override
  final int accusationCount;
// 신고 횟수
  @override
  final int limitedDays;
// 이용 제한 일자
  @override
  final bool visibleYn;

  @override
  String toString() {
    return 'ReplyLimitModel(accusationCount: $accusationCount, limitedDays: $limitedDays, visibleYn: $visibleYn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReplyLimitModelImpl &&
            (identical(other.accusationCount, accusationCount) ||
                other.accusationCount == accusationCount) &&
            (identical(other.limitedDays, limitedDays) ||
                other.limitedDays == limitedDays) &&
            (identical(other.visibleYn, visibleYn) ||
                other.visibleYn == visibleYn));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accusationCount, limitedDays, visibleYn);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReplyLimitModelImplCopyWith<_$ReplyLimitModelImpl> get copyWith =>
      __$$ReplyLimitModelImplCopyWithImpl<_$ReplyLimitModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReplyLimitModelImplToJson(
      this,
    );
  }
}

abstract class _ReplyLimitModel implements ReplyLimitModel {
  factory _ReplyLimitModel(
      {required final int accusationCount,
      required final int limitedDays,
      required final bool visibleYn}) = _$ReplyLimitModelImpl;

  factory _ReplyLimitModel.fromJson(Map<String, dynamic> json) =
      _$ReplyLimitModelImpl.fromJson;

  @override
  int get accusationCount;
  @override // 신고 횟수
  int get limitedDays;
  @override // 이용 제한 일자
  bool get visibleYn;
  @override
  @JsonKey(ignore: true)
  _$$ReplyLimitModelImplCopyWith<_$ReplyLimitModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
