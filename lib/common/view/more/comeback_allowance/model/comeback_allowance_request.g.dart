// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comeback_allowance_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComebackAllowanceRequest _$ComebackAllowanceRequestFromJson(
        Map<String, dynamic> json) =>
    ComebackAllowanceRequest(
      phoneNumber: json['phoneNumber'] as String,
      bankName: json['bankName'] as String,
      accountHolder: json['accountHolder'] as String,
      accountNumber: json['accountNumber'] as String,
    );

Map<String, dynamic> _$ComebackAllowanceRequestToJson(
        ComebackAllowanceRequest instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'bankName': instance.bankName,
      'accountHolder': instance.accountHolder,
      'accountNumber': instance.accountNumber,
    };
