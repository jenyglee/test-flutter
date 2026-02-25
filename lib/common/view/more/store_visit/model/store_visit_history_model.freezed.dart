// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_visit_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StoreVisitHistoryModel _$StoreVisitHistoryModelFromJson(
    Map<String, dynamic> json) {
  return _StoreVisitHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$StoreVisitHistoryModel {
  bool get headManagerYn => throw _privateConstructorUsedError; // 헤드 매니저 여부
  String get preferredSchedule =>
      throw _privateConstructorUsedError; // 선호 일정 (예: "2025-01-21")
  String get inquiryType =>
      throw _privateConstructorUsedError; // 문의 유형 (예: "FRANCHISE_MANAGEMENT")
  String get phoneNumber =>
      throw _privateConstructorUsedError; // 전화번호 (예: "12312321321")
  String get status => throw _privateConstructorUsedError; // 상태 (예: "방문 보류")
  String? get refuseContents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StoreVisitHistoryModelCopyWith<StoreVisitHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreVisitHistoryModelCopyWith<$Res> {
  factory $StoreVisitHistoryModelCopyWith(StoreVisitHistoryModel value,
          $Res Function(StoreVisitHistoryModel) then) =
      _$StoreVisitHistoryModelCopyWithImpl<$Res, StoreVisitHistoryModel>;
  @useResult
  $Res call(
      {bool headManagerYn,
      String preferredSchedule,
      String inquiryType,
      String phoneNumber,
      String status,
      String? refuseContents});
}

/// @nodoc
class _$StoreVisitHistoryModelCopyWithImpl<$Res,
        $Val extends StoreVisitHistoryModel>
    implements $StoreVisitHistoryModelCopyWith<$Res> {
  _$StoreVisitHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headManagerYn = null,
    Object? preferredSchedule = null,
    Object? inquiryType = null,
    Object? phoneNumber = null,
    Object? status = null,
    Object? refuseContents = freezed,
  }) {
    return _then(_value.copyWith(
      headManagerYn: null == headManagerYn
          ? _value.headManagerYn
          : headManagerYn // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredSchedule: null == preferredSchedule
          ? _value.preferredSchedule
          : preferredSchedule // ignore: cast_nullable_to_non_nullable
              as String,
      inquiryType: null == inquiryType
          ? _value.inquiryType
          : inquiryType // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refuseContents: freezed == refuseContents
          ? _value.refuseContents
          : refuseContents // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StoreVisitHistoryModelImplCopyWith<$Res>
    implements $StoreVisitHistoryModelCopyWith<$Res> {
  factory _$$StoreVisitHistoryModelImplCopyWith(
          _$StoreVisitHistoryModelImpl value,
          $Res Function(_$StoreVisitHistoryModelImpl) then) =
      __$$StoreVisitHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool headManagerYn,
      String preferredSchedule,
      String inquiryType,
      String phoneNumber,
      String status,
      String? refuseContents});
}

/// @nodoc
class __$$StoreVisitHistoryModelImplCopyWithImpl<$Res>
    extends _$StoreVisitHistoryModelCopyWithImpl<$Res,
        _$StoreVisitHistoryModelImpl>
    implements _$$StoreVisitHistoryModelImplCopyWith<$Res> {
  __$$StoreVisitHistoryModelImplCopyWithImpl(
      _$StoreVisitHistoryModelImpl _value,
      $Res Function(_$StoreVisitHistoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headManagerYn = null,
    Object? preferredSchedule = null,
    Object? inquiryType = null,
    Object? phoneNumber = null,
    Object? status = null,
    Object? refuseContents = freezed,
  }) {
    return _then(_$StoreVisitHistoryModelImpl(
      headManagerYn: null == headManagerYn
          ? _value.headManagerYn
          : headManagerYn // ignore: cast_nullable_to_non_nullable
              as bool,
      preferredSchedule: null == preferredSchedule
          ? _value.preferredSchedule
          : preferredSchedule // ignore: cast_nullable_to_non_nullable
              as String,
      inquiryType: null == inquiryType
          ? _value.inquiryType
          : inquiryType // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refuseContents: freezed == refuseContents
          ? _value.refuseContents
          : refuseContents // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreVisitHistoryModelImpl implements _StoreVisitHistoryModel {
  _$StoreVisitHistoryModelImpl(
      {required this.headManagerYn,
      required this.preferredSchedule,
      required this.inquiryType,
      required this.phoneNumber,
      required this.status,
      this.refuseContents});

  factory _$StoreVisitHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreVisitHistoryModelImplFromJson(json);

  @override
  final bool headManagerYn;
// 헤드 매니저 여부
  @override
  final String preferredSchedule;
// 선호 일정 (예: "2025-01-21")
  @override
  final String inquiryType;
// 문의 유형 (예: "FRANCHISE_MANAGEMENT")
  @override
  final String phoneNumber;
// 전화번호 (예: "12312321321")
  @override
  final String status;
// 상태 (예: "방문 보류")
  @override
  final String? refuseContents;

  @override
  String toString() {
    return 'StoreVisitHistoryModel(headManagerYn: $headManagerYn, preferredSchedule: $preferredSchedule, inquiryType: $inquiryType, phoneNumber: $phoneNumber, status: $status, refuseContents: $refuseContents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreVisitHistoryModelImpl &&
            (identical(other.headManagerYn, headManagerYn) ||
                other.headManagerYn == headManagerYn) &&
            (identical(other.preferredSchedule, preferredSchedule) ||
                other.preferredSchedule == preferredSchedule) &&
            (identical(other.inquiryType, inquiryType) ||
                other.inquiryType == inquiryType) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.refuseContents, refuseContents) ||
                other.refuseContents == refuseContents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, headManagerYn, preferredSchedule,
      inquiryType, phoneNumber, status, refuseContents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreVisitHistoryModelImplCopyWith<_$StoreVisitHistoryModelImpl>
      get copyWith => __$$StoreVisitHistoryModelImplCopyWithImpl<
          _$StoreVisitHistoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreVisitHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _StoreVisitHistoryModel implements StoreVisitHistoryModel {
  factory _StoreVisitHistoryModel(
      {required final bool headManagerYn,
      required final String preferredSchedule,
      required final String inquiryType,
      required final String phoneNumber,
      required final String status,
      final String? refuseContents}) = _$StoreVisitHistoryModelImpl;

  factory _StoreVisitHistoryModel.fromJson(Map<String, dynamic> json) =
      _$StoreVisitHistoryModelImpl.fromJson;

  @override
  bool get headManagerYn;
  @override // 헤드 매니저 여부
  String get preferredSchedule;
  @override // 선호 일정 (예: "2025-01-21")
  String get inquiryType;
  @override // 문의 유형 (예: "FRANCHISE_MANAGEMENT")
  String get phoneNumber;
  @override // 전화번호 (예: "12312321321")
  String get status;
  @override // 상태 (예: "방문 보류")
  String? get refuseContents;
  @override
  @JsonKey(ignore: true)
  _$$StoreVisitHistoryModelImplCopyWith<_$StoreVisitHistoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
