// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comeback_allowance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComebackAllowanceModel _$ComebackAllowanceModelFromJson(
        Map<String, dynamic> json) =>
    ComebackAllowanceModel(
      phoneNumber: json['phoneNumber'] as String,
      bankName: json['bankName'] as String,
      accountNumber: json['accountNumber'] as String,
      idCardImage: json['idCardImage'] as String,
      bankbookImage: json['bankbookImage'] as String,
      smsImage: json['smsImage'] as String,
    );

Map<String, dynamic> _$ComebackAllowanceModelToJson(
        ComebackAllowanceModel instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'idCardImage': instance.idCardImage,
      'bankbookImage': instance.bankbookImage,
      'smsImage': instance.smsImage,
    };
