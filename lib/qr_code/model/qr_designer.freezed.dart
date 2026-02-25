// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_designer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QrDesigner _$QrDesignerFromJson(Map<String, dynamic> json) {
  return _QrDesigner.fromJson(json);
}

/// @nodoc
mixin _$QrDesigner {
  String? get name => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get mbti => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get birth => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QrDesignerCopyWith<QrDesigner> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QrDesignerCopyWith<$Res> {
  factory $QrDesignerCopyWith(
          QrDesigner value, $Res Function(QrDesigner) then) =
      _$QrDesignerCopyWithImpl<$Res, QrDesigner>;
  @useResult
  $Res call(
      {String? name,
      String? nickname,
      String? mbti,
      String? gender,
      String? birth,
      String? phoneNumber,
      String? address});
}

/// @nodoc
class _$QrDesignerCopyWithImpl<$Res, $Val extends QrDesigner>
    implements $QrDesignerCopyWith<$Res> {
  _$QrDesignerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? nickname = freezed,
    Object? mbti = freezed,
    Object? gender = freezed,
    Object? birth = freezed,
    Object? phoneNumber = freezed,
    Object? address = freezed,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      mbti: freezed == mbti
          ? _value.mbti
          : mbti // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      birth: freezed == birth
          ? _value.birth
          : birth // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QrDesignerImplCopyWith<$Res>
    implements $QrDesignerCopyWith<$Res> {
  factory _$$QrDesignerImplCopyWith(
          _$QrDesignerImpl value, $Res Function(_$QrDesignerImpl) then) =
      __$$QrDesignerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? name,
      String? nickname,
      String? mbti,
      String? gender,
      String? birth,
      String? phoneNumber,
      String? address});
}

/// @nodoc
class __$$QrDesignerImplCopyWithImpl<$Res>
    extends _$QrDesignerCopyWithImpl<$Res, _$QrDesignerImpl>
    implements _$$QrDesignerImplCopyWith<$Res> {
  __$$QrDesignerImplCopyWithImpl(
      _$QrDesignerImpl _value, $Res Function(_$QrDesignerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? nickname = freezed,
    Object? mbti = freezed,
    Object? gender = freezed,
    Object? birth = freezed,
    Object? phoneNumber = freezed,
    Object? address = freezed,
  }) {
    return _then(_$QrDesignerImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      mbti: freezed == mbti
          ? _value.mbti
          : mbti // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      birth: freezed == birth
          ? _value.birth
          : birth // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QrDesignerImpl implements _QrDesigner {
  _$QrDesignerImpl(
      {this.name,
      this.nickname,
      this.mbti,
      this.gender,
      this.birth,
      this.phoneNumber,
      this.address});

  factory _$QrDesignerImpl.fromJson(Map<String, dynamic> json) =>
      _$$QrDesignerImplFromJson(json);

  @override
  final String? name;
  @override
  final String? nickname;
  @override
  final String? mbti;
  @override
  final String? gender;
  @override
  final String? birth;
  @override
  final String? phoneNumber;
  @override
  final String? address;

  @override
  String toString() {
    return 'QrDesigner(name: $name, nickname: $nickname, mbti: $mbti, gender: $gender, birth: $birth, phoneNumber: $phoneNumber, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QrDesignerImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.mbti, mbti) || other.mbti == mbti) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.birth, birth) || other.birth == birth) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, name, nickname, mbti, gender, birth, phoneNumber, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QrDesignerImplCopyWith<_$QrDesignerImpl> get copyWith =>
      __$$QrDesignerImplCopyWithImpl<_$QrDesignerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QrDesignerImplToJson(
      this,
    );
  }
}

abstract class _QrDesigner implements QrDesigner {
  factory _QrDesigner(
      {final String? name,
      final String? nickname,
      final String? mbti,
      final String? gender,
      final String? birth,
      final String? phoneNumber,
      final String? address}) = _$QrDesignerImpl;

  factory _QrDesigner.fromJson(Map<String, dynamic> json) =
      _$QrDesignerImpl.fromJson;

  @override
  String? get name;
  @override
  String? get nickname;
  @override
  String? get mbti;
  @override
  String? get gender;
  @override
  String? get birth;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  @JsonKey(ignore: true)
  _$$QrDesignerImplCopyWith<_$QrDesignerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
