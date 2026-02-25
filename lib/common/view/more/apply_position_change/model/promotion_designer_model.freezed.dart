// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promotion_designer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PromotionDesignerModel _$PromotionDesignerModelFromJson(
    Map<String, dynamic> json) {
  return _PromotionDesignerModel.fromJson(json);
}

/// @nodoc
mixin _$PromotionDesignerModel {
  int get promotionTargetMemberId => throw _privateConstructorUsedError;
  String get beforeDesignerPosition => throw _privateConstructorUsedError;
  String get afterDesignerPosition => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PromotionDesignerModelCopyWith<PromotionDesignerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PromotionDesignerModelCopyWith<$Res> {
  factory $PromotionDesignerModelCopyWith(PromotionDesignerModel value,
          $Res Function(PromotionDesignerModel) then) =
      _$PromotionDesignerModelCopyWithImpl<$Res, PromotionDesignerModel>;
  @useResult
  $Res call(
      {int promotionTargetMemberId,
      String beforeDesignerPosition,
      String afterDesignerPosition});
}

/// @nodoc
class _$PromotionDesignerModelCopyWithImpl<$Res,
        $Val extends PromotionDesignerModel>
    implements $PromotionDesignerModelCopyWith<$Res> {
  _$PromotionDesignerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? promotionTargetMemberId = null,
    Object? beforeDesignerPosition = null,
    Object? afterDesignerPosition = null,
  }) {
    return _then(_value.copyWith(
      promotionTargetMemberId: null == promotionTargetMemberId
          ? _value.promotionTargetMemberId
          : promotionTargetMemberId // ignore: cast_nullable_to_non_nullable
              as int,
      beforeDesignerPosition: null == beforeDesignerPosition
          ? _value.beforeDesignerPosition
          : beforeDesignerPosition // ignore: cast_nullable_to_non_nullable
              as String,
      afterDesignerPosition: null == afterDesignerPosition
          ? _value.afterDesignerPosition
          : afterDesignerPosition // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PromotionDesignerModelImplCopyWith<$Res>
    implements $PromotionDesignerModelCopyWith<$Res> {
  factory _$$PromotionDesignerModelImplCopyWith(
          _$PromotionDesignerModelImpl value,
          $Res Function(_$PromotionDesignerModelImpl) then) =
      __$$PromotionDesignerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int promotionTargetMemberId,
      String beforeDesignerPosition,
      String afterDesignerPosition});
}

/// @nodoc
class __$$PromotionDesignerModelImplCopyWithImpl<$Res>
    extends _$PromotionDesignerModelCopyWithImpl<$Res,
        _$PromotionDesignerModelImpl>
    implements _$$PromotionDesignerModelImplCopyWith<$Res> {
  __$$PromotionDesignerModelImplCopyWithImpl(
      _$PromotionDesignerModelImpl _value,
      $Res Function(_$PromotionDesignerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? promotionTargetMemberId = null,
    Object? beforeDesignerPosition = null,
    Object? afterDesignerPosition = null,
  }) {
    return _then(_$PromotionDesignerModelImpl(
      promotionTargetMemberId: null == promotionTargetMemberId
          ? _value.promotionTargetMemberId
          : promotionTargetMemberId // ignore: cast_nullable_to_non_nullable
              as int,
      beforeDesignerPosition: null == beforeDesignerPosition
          ? _value.beforeDesignerPosition
          : beforeDesignerPosition // ignore: cast_nullable_to_non_nullable
              as String,
      afterDesignerPosition: null == afterDesignerPosition
          ? _value.afterDesignerPosition
          : afterDesignerPosition // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PromotionDesignerModelImpl implements _PromotionDesignerModel {
  const _$PromotionDesignerModelImpl(
      {required this.promotionTargetMemberId,
      required this.beforeDesignerPosition,
      required this.afterDesignerPosition});

  factory _$PromotionDesignerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PromotionDesignerModelImplFromJson(json);

  @override
  final int promotionTargetMemberId;
  @override
  final String beforeDesignerPosition;
  @override
  final String afterDesignerPosition;

  @override
  String toString() {
    return 'PromotionDesignerModel(promotionTargetMemberId: $promotionTargetMemberId, beforeDesignerPosition: $beforeDesignerPosition, afterDesignerPosition: $afterDesignerPosition)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PromotionDesignerModelImpl &&
            (identical(
                    other.promotionTargetMemberId, promotionTargetMemberId) ||
                other.promotionTargetMemberId == promotionTargetMemberId) &&
            (identical(other.beforeDesignerPosition, beforeDesignerPosition) ||
                other.beforeDesignerPosition == beforeDesignerPosition) &&
            (identical(other.afterDesignerPosition, afterDesignerPosition) ||
                other.afterDesignerPosition == afterDesignerPosition));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, promotionTargetMemberId,
      beforeDesignerPosition, afterDesignerPosition);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PromotionDesignerModelImplCopyWith<_$PromotionDesignerModelImpl>
      get copyWith => __$$PromotionDesignerModelImplCopyWithImpl<
          _$PromotionDesignerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PromotionDesignerModelImplToJson(
      this,
    );
  }
}

abstract class _PromotionDesignerModel implements PromotionDesignerModel {
  const factory _PromotionDesignerModel(
          {required final int promotionTargetMemberId,
          required final String beforeDesignerPosition,
          required final String afterDesignerPosition}) =
      _$PromotionDesignerModelImpl;

  factory _PromotionDesignerModel.fromJson(Map<String, dynamic> json) =
      _$PromotionDesignerModelImpl.fromJson;

  @override
  int get promotionTargetMemberId;
  @override
  String get beforeDesignerPosition;
  @override
  String get afterDesignerPosition;
  @override
  @JsonKey(ignore: true)
  _$$PromotionDesignerModelImplCopyWith<_$PromotionDesignerModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
