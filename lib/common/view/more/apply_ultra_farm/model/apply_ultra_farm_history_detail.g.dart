// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_ultra_farm_history_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyUltraFarmHistoryDetailImpl _$$ApplyUltraFarmHistoryDetailImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyUltraFarmHistoryDetailImpl(
      name: json['name'] as String,
      storeName: json['storeName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      residentRegistrationFirstNumber:
          json['residentRegistrationFirstNumber'] as String,
      residentRegistrationSecondNumber:
          json['residentRegistrationSecondNumber'] as String,
      bankName: json['bankName'] as String,
      accountHolder: json['accountHolder'] as String,
      accountNumber: json['accountNumber'] as String,
      status: json['status'] as String,
      refuseContents: json['refuseContents'] as String?,
    );

Map<String, dynamic> _$$ApplyUltraFarmHistoryDetailImplToJson(
        _$ApplyUltraFarmHistoryDetailImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'storeName': instance.storeName,
      'phoneNumber': instance.phoneNumber,
      'residentRegistrationFirstNumber':
          instance.residentRegistrationFirstNumber,
      'residentRegistrationSecondNumber':
          instance.residentRegistrationSecondNumber,
      'bankName': instance.bankName,
      'accountHolder': instance.accountHolder,
      'accountNumber': instance.accountNumber,
      'status': instance.status,
      'refuseContents': instance.refuseContents,
    };
