// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_ultra_farm_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyUltraFarmHistoryImpl _$$ApplyUltraFarmHistoryImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyUltraFarmHistoryImpl(
      isCompleted: json['isCompleted'] as bool,
      ultraFarmId: json['ultraFarmId'] as String,
      residentRegistrationFirstNumber:
          json['residentRegistrationFirstNumber'] as String,
      residentRegistrationSecondNumber:
          json['residentRegistrationSecondNumber'] as String,
      bankName: json['bankName'] as String,
      accountHolder: json['accountHolder'] as String,
      accountNumber: json['accountNumber'] as String,
    );

Map<String, dynamic> _$$ApplyUltraFarmHistoryImplToJson(
        _$ApplyUltraFarmHistoryImpl instance) =>
    <String, dynamic>{
      'isCompleted': instance.isCompleted,
      'ultraFarmId': instance.ultraFarmId,
      'residentRegistrationFirstNumber':
          instance.residentRegistrationFirstNumber,
      'residentRegistrationSecondNumber':
          instance.residentRegistrationSecondNumber,
      'bankName': instance.bankName,
      'accountHolder': instance.accountHolder,
      'accountNumber': instance.accountNumber,
    };
