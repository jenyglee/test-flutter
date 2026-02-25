// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comeback_allowance_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComebackAllowanceHistoryModelImpl
    _$$ComebackAllowanceHistoryModelImplFromJson(Map<String, dynamic> json) =>
        _$ComebackAllowanceHistoryModelImpl(
          id: (json['id'] as num).toInt(),
          appliedAt: json['appliedAt'] as String,
          appType: json['appType'] as String,
          brandType: json['brandType'] as String,
          storeName: json['storeName'] as String,
          applicantName: json['applicantName'] as String,
          phoneNumber: json['phoneNumber'] as String,
          bankName: json['bankName'] as String,
          accountHolder: json['accountHolder'] as String,
          accountNumber: json['accountNumber'] as String,
          idCardImageUrl: json['idCardImageUrl'] as String,
          bankbookImageUrl: json['bankbookImageUrl'] as String,
          messageImageUrl: json['messageImageUrl'] as String,
          status: json['status'] as String,
          rejectionReason: json['rejectionReason'] as String?,
          processedAt: json['processedAt'] as String?,
        );

Map<String, dynamic> _$$ComebackAllowanceHistoryModelImplToJson(
        _$ComebackAllowanceHistoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'appliedAt': instance.appliedAt,
      'appType': instance.appType,
      'brandType': instance.brandType,
      'storeName': instance.storeName,
      'applicantName': instance.applicantName,
      'phoneNumber': instance.phoneNumber,
      'bankName': instance.bankName,
      'accountHolder': instance.accountHolder,
      'accountNumber': instance.accountNumber,
      'idCardImageUrl': instance.idCardImageUrl,
      'bankbookImageUrl': instance.bankbookImageUrl,
      'messageImageUrl': instance.messageImageUrl,
      'status': instance.status,
      'rejectionReason': instance.rejectionReason,
      'processedAt': instance.processedAt,
    };
