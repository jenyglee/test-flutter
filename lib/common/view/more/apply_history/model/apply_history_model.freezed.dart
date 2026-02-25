// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apply_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApplyHistoryModel _$ApplyHistoryModelFromJson(Map<String, dynamic> json) {
  return _ApplyHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$ApplyHistoryModel {
  String get applicationType => throw _privateConstructorUsedError; // 신청 유형
  int get id => throw _privateConstructorUsedError; // 고유 ID
  String get name => throw _privateConstructorUsedError; // 신청 이름
  String get date => throw _privateConstructorUsedError; // 신청 날짜
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplyHistoryModelCopyWith<ApplyHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyHistoryModelCopyWith<$Res> {
  factory $ApplyHistoryModelCopyWith(
          ApplyHistoryModel value, $Res Function(ApplyHistoryModel) then) =
      _$ApplyHistoryModelCopyWithImpl<$Res, ApplyHistoryModel>;
  @useResult
  $Res call(
      {String applicationType,
      int id,
      String name,
      String date,
      String status});
}

/// @nodoc
class _$ApplyHistoryModelCopyWithImpl<$Res, $Val extends ApplyHistoryModel>
    implements $ApplyHistoryModelCopyWith<$Res> {
  _$ApplyHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationType = null,
    Object? id = null,
    Object? name = null,
    Object? date = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      applicationType: null == applicationType
          ? _value.applicationType
          : applicationType // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApplyHistoryModelImplCopyWith<$Res>
    implements $ApplyHistoryModelCopyWith<$Res> {
  factory _$$ApplyHistoryModelImplCopyWith(_$ApplyHistoryModelImpl value,
          $Res Function(_$ApplyHistoryModelImpl) then) =
      __$$ApplyHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String applicationType,
      int id,
      String name,
      String date,
      String status});
}

/// @nodoc
class __$$ApplyHistoryModelImplCopyWithImpl<$Res>
    extends _$ApplyHistoryModelCopyWithImpl<$Res, _$ApplyHistoryModelImpl>
    implements _$$ApplyHistoryModelImplCopyWith<$Res> {
  __$$ApplyHistoryModelImplCopyWithImpl(_$ApplyHistoryModelImpl _value,
      $Res Function(_$ApplyHistoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationType = null,
    Object? id = null,
    Object? name = null,
    Object? date = null,
    Object? status = null,
  }) {
    return _then(_$ApplyHistoryModelImpl(
      applicationType: null == applicationType
          ? _value.applicationType
          : applicationType // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyHistoryModelImpl implements _ApplyHistoryModel {
  const _$ApplyHistoryModelImpl(
      {required this.applicationType,
      required this.id,
      required this.name,
      required this.date,
      required this.status});

  factory _$ApplyHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyHistoryModelImplFromJson(json);

  @override
  final String applicationType;
// 신청 유형
  @override
  final int id;
// 고유 ID
  @override
  final String name;
// 신청 이름
  @override
  final String date;
// 신청 날짜
  @override
  final String status;

  @override
  String toString() {
    return 'ApplyHistoryModel(applicationType: $applicationType, id: $id, name: $name, date: $date, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyHistoryModelImpl &&
            (identical(other.applicationType, applicationType) ||
                other.applicationType == applicationType) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, applicationType, id, name, date, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyHistoryModelImplCopyWith<_$ApplyHistoryModelImpl> get copyWith =>
      __$$ApplyHistoryModelImplCopyWithImpl<_$ApplyHistoryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _ApplyHistoryModel implements ApplyHistoryModel {
  const factory _ApplyHistoryModel(
      {required final String applicationType,
      required final int id,
      required final String name,
      required final String date,
      required final String status}) = _$ApplyHistoryModelImpl;

  factory _ApplyHistoryModel.fromJson(Map<String, dynamic> json) =
      _$ApplyHistoryModelImpl.fromJson;

  @override
  String get applicationType;
  @override // 신청 유형
  int get id;
  @override // 고유 ID
  String get name;
  @override // 신청 이름
  String get date;
  @override // 신청 날짜
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$ApplyHistoryModelImplCopyWith<_$ApplyHistoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
