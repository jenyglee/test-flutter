// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comeback_allowance_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ComebackAllowanceHistoryModel _$ComebackAllowanceHistoryModelFromJson(
    Map<String, dynamic> json) {
  return _ComebackAllowanceHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$ComebackAllowanceHistoryModel {
  int get id => throw _privateConstructorUsedError; // 신청 ID
  String get appliedAt => throw _privateConstructorUsedError; // 신청일시
  String get appType => throw _privateConstructorUsedError; // 앱 타입
  String get brandType => throw _privateConstructorUsedError; // 브랜드 타입
  String get storeName => throw _privateConstructorUsedError; // 매장명
  String get applicantName => throw _privateConstructorUsedError; // 신청자명
  String get phoneNumber => throw _privateConstructorUsedError; // 연락처
  String get bankName => throw _privateConstructorUsedError; // 은행명
  String get accountHolder => throw _privateConstructorUsedError; // 예금주
  String get accountNumber => throw _privateConstructorUsedError; // 계좌번호
  String get idCardImageUrl =>
      throw _privateConstructorUsedError; // 신분증 이미지 URL
  String get bankbookImageUrl =>
      throw _privateConstructorUsedError; // 통장 이미지 URL
  String get messageImageUrl =>
      throw _privateConstructorUsedError; // 문자 수신 화면 이미지 URL
  String get status => throw _privateConstructorUsedError; // 처리 상태
  String? get rejectionReason => throw _privateConstructorUsedError; // 거절 사유
  String? get processedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ComebackAllowanceHistoryModelCopyWith<ComebackAllowanceHistoryModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComebackAllowanceHistoryModelCopyWith<$Res> {
  factory $ComebackAllowanceHistoryModelCopyWith(
          ComebackAllowanceHistoryModel value,
          $Res Function(ComebackAllowanceHistoryModel) then) =
      _$ComebackAllowanceHistoryModelCopyWithImpl<$Res,
          ComebackAllowanceHistoryModel>;
  @useResult
  $Res call(
      {int id,
      String appliedAt,
      String appType,
      String brandType,
      String storeName,
      String applicantName,
      String phoneNumber,
      String bankName,
      String accountHolder,
      String accountNumber,
      String idCardImageUrl,
      String bankbookImageUrl,
      String messageImageUrl,
      String status,
      String? rejectionReason,
      String? processedAt});
}

/// @nodoc
class _$ComebackAllowanceHistoryModelCopyWithImpl<$Res,
        $Val extends ComebackAllowanceHistoryModel>
    implements $ComebackAllowanceHistoryModelCopyWith<$Res> {
  _$ComebackAllowanceHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? appliedAt = null,
    Object? appType = null,
    Object? brandType = null,
    Object? storeName = null,
    Object? applicantName = null,
    Object? phoneNumber = null,
    Object? bankName = null,
    Object? accountHolder = null,
    Object? accountNumber = null,
    Object? idCardImageUrl = null,
    Object? bankbookImageUrl = null,
    Object? messageImageUrl = null,
    Object? status = null,
    Object? rejectionReason = freezed,
    Object? processedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      appliedAt: null == appliedAt
          ? _value.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
              as String,
      appType: null == appType
          ? _value.appType
          : appType // ignore: cast_nullable_to_non_nullable
              as String,
      brandType: null == brandType
          ? _value.brandType
          : brandType // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      applicantName: null == applicantName
          ? _value.applicantName
          : applicantName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      accountHolder: null == accountHolder
          ? _value.accountHolder
          : accountHolder // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      idCardImageUrl: null == idCardImageUrl
          ? _value.idCardImageUrl
          : idCardImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      bankbookImageUrl: null == bankbookImageUrl
          ? _value.bankbookImageUrl
          : bankbookImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      messageImageUrl: null == messageImageUrl
          ? _value.messageImageUrl
          : messageImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      processedAt: freezed == processedAt
          ? _value.processedAt
          : processedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ComebackAllowanceHistoryModelImplCopyWith<$Res>
    implements $ComebackAllowanceHistoryModelCopyWith<$Res> {
  factory _$$ComebackAllowanceHistoryModelImplCopyWith(
          _$ComebackAllowanceHistoryModelImpl value,
          $Res Function(_$ComebackAllowanceHistoryModelImpl) then) =
      __$$ComebackAllowanceHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String appliedAt,
      String appType,
      String brandType,
      String storeName,
      String applicantName,
      String phoneNumber,
      String bankName,
      String accountHolder,
      String accountNumber,
      String idCardImageUrl,
      String bankbookImageUrl,
      String messageImageUrl,
      String status,
      String? rejectionReason,
      String? processedAt});
}

/// @nodoc
class __$$ComebackAllowanceHistoryModelImplCopyWithImpl<$Res>
    extends _$ComebackAllowanceHistoryModelCopyWithImpl<$Res,
        _$ComebackAllowanceHistoryModelImpl>
    implements _$$ComebackAllowanceHistoryModelImplCopyWith<$Res> {
  __$$ComebackAllowanceHistoryModelImplCopyWithImpl(
      _$ComebackAllowanceHistoryModelImpl _value,
      $Res Function(_$ComebackAllowanceHistoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? appliedAt = null,
    Object? appType = null,
    Object? brandType = null,
    Object? storeName = null,
    Object? applicantName = null,
    Object? phoneNumber = null,
    Object? bankName = null,
    Object? accountHolder = null,
    Object? accountNumber = null,
    Object? idCardImageUrl = null,
    Object? bankbookImageUrl = null,
    Object? messageImageUrl = null,
    Object? status = null,
    Object? rejectionReason = freezed,
    Object? processedAt = freezed,
  }) {
    return _then(_$ComebackAllowanceHistoryModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      appliedAt: null == appliedAt
          ? _value.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
              as String,
      appType: null == appType
          ? _value.appType
          : appType // ignore: cast_nullable_to_non_nullable
              as String,
      brandType: null == brandType
          ? _value.brandType
          : brandType // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      applicantName: null == applicantName
          ? _value.applicantName
          : applicantName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      accountHolder: null == accountHolder
          ? _value.accountHolder
          : accountHolder // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      idCardImageUrl: null == idCardImageUrl
          ? _value.idCardImageUrl
          : idCardImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      bankbookImageUrl: null == bankbookImageUrl
          ? _value.bankbookImageUrl
          : bankbookImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      messageImageUrl: null == messageImageUrl
          ? _value.messageImageUrl
          : messageImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      processedAt: freezed == processedAt
          ? _value.processedAt
          : processedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ComebackAllowanceHistoryModelImpl
    implements _ComebackAllowanceHistoryModel {
  _$ComebackAllowanceHistoryModelImpl(
      {required this.id,
      required this.appliedAt,
      required this.appType,
      required this.brandType,
      required this.storeName,
      required this.applicantName,
      required this.phoneNumber,
      required this.bankName,
      required this.accountHolder,
      required this.accountNumber,
      required this.idCardImageUrl,
      required this.bankbookImageUrl,
      required this.messageImageUrl,
      required this.status,
      this.rejectionReason,
      this.processedAt});

  factory _$ComebackAllowanceHistoryModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ComebackAllowanceHistoryModelImplFromJson(json);

  @override
  final int id;
// 신청 ID
  @override
  final String appliedAt;
// 신청일시
  @override
  final String appType;
// 앱 타입
  @override
  final String brandType;
// 브랜드 타입
  @override
  final String storeName;
// 매장명
  @override
  final String applicantName;
// 신청자명
  @override
  final String phoneNumber;
// 연락처
  @override
  final String bankName;
// 은행명
  @override
  final String accountHolder;
// 예금주
  @override
  final String accountNumber;
// 계좌번호
  @override
  final String idCardImageUrl;
// 신분증 이미지 URL
  @override
  final String bankbookImageUrl;
// 통장 이미지 URL
  @override
  final String messageImageUrl;
// 문자 수신 화면 이미지 URL
  @override
  final String status;
// 처리 상태
  @override
  final String? rejectionReason;
// 거절 사유
  @override
  final String? processedAt;

  @override
  String toString() {
    return 'ComebackAllowanceHistoryModel(id: $id, appliedAt: $appliedAt, appType: $appType, brandType: $brandType, storeName: $storeName, applicantName: $applicantName, phoneNumber: $phoneNumber, bankName: $bankName, accountHolder: $accountHolder, accountNumber: $accountNumber, idCardImageUrl: $idCardImageUrl, bankbookImageUrl: $bankbookImageUrl, messageImageUrl: $messageImageUrl, status: $status, rejectionReason: $rejectionReason, processedAt: $processedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComebackAllowanceHistoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.appType, appType) || other.appType == appType) &&
            (identical(other.brandType, brandType) ||
                other.brandType == brandType) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.accountHolder, accountHolder) ||
                other.accountHolder == accountHolder) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.idCardImageUrl, idCardImageUrl) ||
                other.idCardImageUrl == idCardImageUrl) &&
            (identical(other.bankbookImageUrl, bankbookImageUrl) ||
                other.bankbookImageUrl == bankbookImageUrl) &&
            (identical(other.messageImageUrl, messageImageUrl) ||
                other.messageImageUrl == messageImageUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.processedAt, processedAt) ||
                other.processedAt == processedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      appliedAt,
      appType,
      brandType,
      storeName,
      applicantName,
      phoneNumber,
      bankName,
      accountHolder,
      accountNumber,
      idCardImageUrl,
      bankbookImageUrl,
      messageImageUrl,
      status,
      rejectionReason,
      processedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ComebackAllowanceHistoryModelImplCopyWith<
          _$ComebackAllowanceHistoryModelImpl>
      get copyWith => __$$ComebackAllowanceHistoryModelImplCopyWithImpl<
          _$ComebackAllowanceHistoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ComebackAllowanceHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _ComebackAllowanceHistoryModel
    implements ComebackAllowanceHistoryModel {
  factory _ComebackAllowanceHistoryModel(
      {required final int id,
      required final String appliedAt,
      required final String appType,
      required final String brandType,
      required final String storeName,
      required final String applicantName,
      required final String phoneNumber,
      required final String bankName,
      required final String accountHolder,
      required final String accountNumber,
      required final String idCardImageUrl,
      required final String bankbookImageUrl,
      required final String messageImageUrl,
      required final String status,
      final String? rejectionReason,
      final String? processedAt}) = _$ComebackAllowanceHistoryModelImpl;

  factory _ComebackAllowanceHistoryModel.fromJson(Map<String, dynamic> json) =
      _$ComebackAllowanceHistoryModelImpl.fromJson;

  @override
  int get id;
  @override // 신청 ID
  String get appliedAt;
  @override // 신청일시
  String get appType;
  @override // 앱 타입
  String get brandType;
  @override // 브랜드 타입
  String get storeName;
  @override // 매장명
  String get applicantName;
  @override // 신청자명
  String get phoneNumber;
  @override // 연락처
  String get bankName;
  @override // 은행명
  String get accountHolder;
  @override // 예금주
  String get accountNumber;
  @override // 계좌번호
  String get idCardImageUrl;
  @override // 신분증 이미지 URL
  String get bankbookImageUrl;
  @override // 통장 이미지 URL
  String get messageImageUrl;
  @override // 문자 수신 화면 이미지 URL
  String get status;
  @override // 처리 상태
  String? get rejectionReason;
  @override // 거절 사유
  String? get processedAt;
  @override
  @JsonKey(ignore: true)
  _$$ComebackAllowanceHistoryModelImplCopyWith<
          _$ComebackAllowanceHistoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
