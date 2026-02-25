// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apply_resort_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApplyResortModel _$ApplyResortModelFromJson(Map<String, dynamic> json) {
  return _ApplyResortModel.fromJson(json);
}

/// @nodoc
mixin _$ApplyResortModel {
  String get joinDate =>
      throw _privateConstructorUsedError; // 가입 날짜 (예: "2024-12-12")
  String get resort =>
      throw _privateConstructorUsedError; // 리조트 이름 (예: "HANHWA")
  String get accommodation => throw _privateConstructorUsedError; // 숙박 형태
  String get roomType => throw _privateConstructorUsedError; // 방 종류
  String get name => throw _privateConstructorUsedError; // 이름
  String get phoneNumber => throw _privateConstructorUsedError; // 전화번호
  int get numberOfPeople => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplyResortModelCopyWith<ApplyResortModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplyResortModelCopyWith<$Res> {
  factory $ApplyResortModelCopyWith(
          ApplyResortModel value, $Res Function(ApplyResortModel) then) =
      _$ApplyResortModelCopyWithImpl<$Res, ApplyResortModel>;
  @useResult
  $Res call(
      {String joinDate,
      String resort,
      String accommodation,
      String roomType,
      String name,
      String phoneNumber,
      int numberOfPeople});
}

/// @nodoc
class _$ApplyResortModelCopyWithImpl<$Res, $Val extends ApplyResortModel>
    implements $ApplyResortModelCopyWith<$Res> {
  _$ApplyResortModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? joinDate = null,
    Object? resort = null,
    Object? accommodation = null,
    Object? roomType = null,
    Object? name = null,
    Object? phoneNumber = null,
    Object? numberOfPeople = null,
  }) {
    return _then(_value.copyWith(
      joinDate: null == joinDate
          ? _value.joinDate
          : joinDate // ignore: cast_nullable_to_non_nullable
              as String,
      resort: null == resort
          ? _value.resort
          : resort // ignore: cast_nullable_to_non_nullable
              as String,
      accommodation: null == accommodation
          ? _value.accommodation
          : accommodation // ignore: cast_nullable_to_non_nullable
              as String,
      roomType: null == roomType
          ? _value.roomType
          : roomType // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      numberOfPeople: null == numberOfPeople
          ? _value.numberOfPeople
          : numberOfPeople // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApplyResortModelImplCopyWith<$Res>
    implements $ApplyResortModelCopyWith<$Res> {
  factory _$$ApplyResortModelImplCopyWith(_$ApplyResortModelImpl value,
          $Res Function(_$ApplyResortModelImpl) then) =
      __$$ApplyResortModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String joinDate,
      String resort,
      String accommodation,
      String roomType,
      String name,
      String phoneNumber,
      int numberOfPeople});
}

/// @nodoc
class __$$ApplyResortModelImplCopyWithImpl<$Res>
    extends _$ApplyResortModelCopyWithImpl<$Res, _$ApplyResortModelImpl>
    implements _$$ApplyResortModelImplCopyWith<$Res> {
  __$$ApplyResortModelImplCopyWithImpl(_$ApplyResortModelImpl _value,
      $Res Function(_$ApplyResortModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? joinDate = null,
    Object? resort = null,
    Object? accommodation = null,
    Object? roomType = null,
    Object? name = null,
    Object? phoneNumber = null,
    Object? numberOfPeople = null,
  }) {
    return _then(_$ApplyResortModelImpl(
      joinDate: null == joinDate
          ? _value.joinDate
          : joinDate // ignore: cast_nullable_to_non_nullable
              as String,
      resort: null == resort
          ? _value.resort
          : resort // ignore: cast_nullable_to_non_nullable
              as String,
      accommodation: null == accommodation
          ? _value.accommodation
          : accommodation // ignore: cast_nullable_to_non_nullable
              as String,
      roomType: null == roomType
          ? _value.roomType
          : roomType // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      numberOfPeople: null == numberOfPeople
          ? _value.numberOfPeople
          : numberOfPeople // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplyResortModelImpl implements _ApplyResortModel {
  _$ApplyResortModelImpl(
      {required this.joinDate,
      required this.resort,
      required this.accommodation,
      required this.roomType,
      required this.name,
      required this.phoneNumber,
      required this.numberOfPeople});

  factory _$ApplyResortModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplyResortModelImplFromJson(json);

  @override
  final String joinDate;
// 가입 날짜 (예: "2024-12-12")
  @override
  final String resort;
// 리조트 이름 (예: "HANHWA")
  @override
  final String accommodation;
// 숙박 형태
  @override
  final String roomType;
// 방 종류
  @override
  final String name;
// 이름
  @override
  final String phoneNumber;
// 전화번호
  @override
  final int numberOfPeople;

  @override
  String toString() {
    return 'ApplyResortModel(joinDate: $joinDate, resort: $resort, accommodation: $accommodation, roomType: $roomType, name: $name, phoneNumber: $phoneNumber, numberOfPeople: $numberOfPeople)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyResortModelImpl &&
            (identical(other.joinDate, joinDate) ||
                other.joinDate == joinDate) &&
            (identical(other.resort, resort) || other.resort == resort) &&
            (identical(other.accommodation, accommodation) ||
                other.accommodation == accommodation) &&
            (identical(other.roomType, roomType) ||
                other.roomType == roomType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.numberOfPeople, numberOfPeople) ||
                other.numberOfPeople == numberOfPeople));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, joinDate, resort, accommodation,
      roomType, name, phoneNumber, numberOfPeople);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyResortModelImplCopyWith<_$ApplyResortModelImpl> get copyWith =>
      __$$ApplyResortModelImplCopyWithImpl<_$ApplyResortModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplyResortModelImplToJson(
      this,
    );
  }
}

abstract class _ApplyResortModel implements ApplyResortModel {
  factory _ApplyResortModel(
      {required final String joinDate,
      required final String resort,
      required final String accommodation,
      required final String roomType,
      required final String name,
      required final String phoneNumber,
      required final int numberOfPeople}) = _$ApplyResortModelImpl;

  factory _ApplyResortModel.fromJson(Map<String, dynamic> json) =
      _$ApplyResortModelImpl.fromJson;

  @override
  String get joinDate;
  @override // 가입 날짜 (예: "2024-12-12")
  String get resort;
  @override // 리조트 이름 (예: "HANHWA")
  String get accommodation;
  @override // 숙박 형태
  String get roomType;
  @override // 방 종류
  String get name;
  @override // 이름
  String get phoneNumber;
  @override // 전화번호
  int get numberOfPeople;
  @override
  @JsonKey(ignore: true)
  _$$ApplyResortModelImplCopyWith<_$ApplyResortModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
