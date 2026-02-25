// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_setting_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PushSettingModel _$PushSettingModelFromJson(Map<String, dynamic> json) {
  return _PushSettingModel.fromJson(json);
}

/// @nodoc
mixin _$PushSettingModel {
  bool get isEmailPush => throw _privateConstructorUsedError;
  bool get isSmsPush => throw _privateConstructorUsedError;
  bool get isAppPush => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PushSettingModelCopyWith<PushSettingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PushSettingModelCopyWith<$Res> {
  factory $PushSettingModelCopyWith(
          PushSettingModel value, $Res Function(PushSettingModel) then) =
      _$PushSettingModelCopyWithImpl<$Res, PushSettingModel>;
  @useResult
  $Res call({bool isEmailPush, bool isSmsPush, bool isAppPush});
}

/// @nodoc
class _$PushSettingModelCopyWithImpl<$Res, $Val extends PushSettingModel>
    implements $PushSettingModelCopyWith<$Res> {
  _$PushSettingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isEmailPush = null,
    Object? isSmsPush = null,
    Object? isAppPush = null,
  }) {
    return _then(_value.copyWith(
      isEmailPush: null == isEmailPush
          ? _value.isEmailPush
          : isEmailPush // ignore: cast_nullable_to_non_nullable
              as bool,
      isSmsPush: null == isSmsPush
          ? _value.isSmsPush
          : isSmsPush // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppPush: null == isAppPush
          ? _value.isAppPush
          : isAppPush // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PushSettingModelImplCopyWith<$Res>
    implements $PushSettingModelCopyWith<$Res> {
  factory _$$PushSettingModelImplCopyWith(_$PushSettingModelImpl value,
          $Res Function(_$PushSettingModelImpl) then) =
      __$$PushSettingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isEmailPush, bool isSmsPush, bool isAppPush});
}

/// @nodoc
class __$$PushSettingModelImplCopyWithImpl<$Res>
    extends _$PushSettingModelCopyWithImpl<$Res, _$PushSettingModelImpl>
    implements _$$PushSettingModelImplCopyWith<$Res> {
  __$$PushSettingModelImplCopyWithImpl(_$PushSettingModelImpl _value,
      $Res Function(_$PushSettingModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isEmailPush = null,
    Object? isSmsPush = null,
    Object? isAppPush = null,
  }) {
    return _then(_$PushSettingModelImpl(
      isEmailPush: null == isEmailPush
          ? _value.isEmailPush
          : isEmailPush // ignore: cast_nullable_to_non_nullable
              as bool,
      isSmsPush: null == isSmsPush
          ? _value.isSmsPush
          : isSmsPush // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppPush: null == isAppPush
          ? _value.isAppPush
          : isAppPush // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PushSettingModelImpl implements _PushSettingModel {
  _$PushSettingModelImpl(
      {required this.isEmailPush,
      required this.isSmsPush,
      required this.isAppPush});

  factory _$PushSettingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PushSettingModelImplFromJson(json);

  @override
  final bool isEmailPush;
  @override
  final bool isSmsPush;
  @override
  final bool isAppPush;

  @override
  String toString() {
    return 'PushSettingModel(isEmailPush: $isEmailPush, isSmsPush: $isSmsPush, isAppPush: $isAppPush)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PushSettingModelImpl &&
            (identical(other.isEmailPush, isEmailPush) ||
                other.isEmailPush == isEmailPush) &&
            (identical(other.isSmsPush, isSmsPush) ||
                other.isSmsPush == isSmsPush) &&
            (identical(other.isAppPush, isAppPush) ||
                other.isAppPush == isAppPush));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isEmailPush, isSmsPush, isAppPush);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PushSettingModelImplCopyWith<_$PushSettingModelImpl> get copyWith =>
      __$$PushSettingModelImplCopyWithImpl<_$PushSettingModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PushSettingModelImplToJson(
      this,
    );
  }
}

abstract class _PushSettingModel implements PushSettingModel {
  factory _PushSettingModel(
      {required final bool isEmailPush,
      required final bool isSmsPush,
      required final bool isAppPush}) = _$PushSettingModelImpl;

  factory _PushSettingModel.fromJson(Map<String, dynamic> json) =
      _$PushSettingModelImpl.fromJson;

  @override
  bool get isEmailPush;
  @override
  bool get isSmsPush;
  @override
  bool get isAppPush;
  @override
  @JsonKey(ignore: true)
  _$$PushSettingModelImplCopyWith<_$PushSettingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
