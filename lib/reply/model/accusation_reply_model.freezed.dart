// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accusation_reply_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AccusationReplyModel _$AccusationReplyModelFromJson(Map<String, dynamic> json) {
  return _AccusationReplyModel.fromJson(json);
}

/// @nodoc
mixin _$AccusationReplyModel {
  int get accusationCount => throw _privateConstructorUsedError; // 신고 횟수
  int get limitedDays => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AccusationReplyModelCopyWith<AccusationReplyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccusationReplyModelCopyWith<$Res> {
  factory $AccusationReplyModelCopyWith(AccusationReplyModel value,
          $Res Function(AccusationReplyModel) then) =
      _$AccusationReplyModelCopyWithImpl<$Res, AccusationReplyModel>;
  @useResult
  $Res call({int accusationCount, int limitedDays});
}

/// @nodoc
class _$AccusationReplyModelCopyWithImpl<$Res,
        $Val extends AccusationReplyModel>
    implements $AccusationReplyModelCopyWith<$Res> {
  _$AccusationReplyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accusationCount = null,
    Object? limitedDays = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AccusationReplyModelImplCopyWith<$Res>
    implements $AccusationReplyModelCopyWith<$Res> {
  factory _$$AccusationReplyModelImplCopyWith(_$AccusationReplyModelImpl value,
          $Res Function(_$AccusationReplyModelImpl) then) =
      __$$AccusationReplyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int accusationCount, int limitedDays});
}

/// @nodoc
class __$$AccusationReplyModelImplCopyWithImpl<$Res>
    extends _$AccusationReplyModelCopyWithImpl<$Res, _$AccusationReplyModelImpl>
    implements _$$AccusationReplyModelImplCopyWith<$Res> {
  __$$AccusationReplyModelImplCopyWithImpl(_$AccusationReplyModelImpl _value,
      $Res Function(_$AccusationReplyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accusationCount = null,
    Object? limitedDays = null,
  }) {
    return _then(_$AccusationReplyModelImpl(
      accusationCount: null == accusationCount
          ? _value.accusationCount
          : accusationCount // ignore: cast_nullable_to_non_nullable
              as int,
      limitedDays: null == limitedDays
          ? _value.limitedDays
          : limitedDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccusationReplyModelImpl implements _AccusationReplyModel {
  _$AccusationReplyModelImpl(
      {required this.accusationCount, required this.limitedDays});

  factory _$AccusationReplyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccusationReplyModelImplFromJson(json);

  @override
  final int accusationCount;
// 신고 횟수
  @override
  final int limitedDays;

  @override
  String toString() {
    return 'AccusationReplyModel(accusationCount: $accusationCount, limitedDays: $limitedDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccusationReplyModelImpl &&
            (identical(other.accusationCount, accusationCount) ||
                other.accusationCount == accusationCount) &&
            (identical(other.limitedDays, limitedDays) ||
                other.limitedDays == limitedDays));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, accusationCount, limitedDays);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AccusationReplyModelImplCopyWith<_$AccusationReplyModelImpl>
      get copyWith =>
          __$$AccusationReplyModelImplCopyWithImpl<_$AccusationReplyModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccusationReplyModelImplToJson(
      this,
    );
  }
}

abstract class _AccusationReplyModel implements AccusationReplyModel {
  factory _AccusationReplyModel(
      {required final int accusationCount,
      required final int limitedDays}) = _$AccusationReplyModelImpl;

  factory _AccusationReplyModel.fromJson(Map<String, dynamic> json) =
      _$AccusationReplyModelImpl.fromJson;

  @override
  int get accusationCount;
  @override // 신고 횟수
  int get limitedDays;
  @override
  @JsonKey(ignore: true)
  _$$AccusationReplyModelImplCopyWith<_$AccusationReplyModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
